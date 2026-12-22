import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/media/network_media.dart';
import '../../../l10n/app_localizations.dart';
import '../../discover/domain/destination.dart';
import '../../experience/presentation/widgets/panorama_viewer.dart';
import '../../timeline/domain/timeline_selection_controller.dart';
import '../data/time_travel_repository.dart';

/// A short film through a place's history (slow camera moves over each
/// period, with spoken narration and subtitles) that ends in an interactive
/// 360° view where the visitor switches between the periods.
class TimeTravelScreen extends StatefulWidget {
  const TimeTravelScreen({
    required this.destination,
    this.repository,
    this.voice = const NarrationVoice(),
    super.key,
  });

  final Destination destination;
  final TimeTravelRepository? repository;
  final NarrationVoice voice;

  @override
  State<TimeTravelScreen> createState() => _TimeTravelScreenState();
}

class _FilmStep {
  const _FilmStep(this.periodIndex, this.text);

  final int periodIndex;
  final String text;
}

class _TimeTravelScreenState extends State<TimeTravelScreen>
    with SingleTickerProviderStateMixin {
  TimeTravelPlace? _place;
  List<_FilmStep> _steps = const [];
  int _step = 0;
  bool _exploring = false;
  int _run = 0;
  int _selectedPeriod = 0;
  final Map<String, ui.Image> _images = {};
  CameraOrientation _orientation = CameraOrientation.initial;
  late final AnimationController _camera = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 8),
  );

  String get _language => TimeTravelPeriod.narrationLanguage(
    Localizations.localeOf(context).languageCode,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_place == null) unawaited(_load());
  }

  Future<void> _load() async {
    final repository = widget.repository ?? TimeTravelRepository();
    final place = await repository.forDestination(widget.destination.id);
    if (!mounted || place == null) return;
    setState(() {
      _place = place;
      _steps = [
        for (var i = 0; i < place.periods.length; i++)
          for (final line in place.periods[i].lines(_language))
            _FilmStep(i, line),
      ];
    });
    for (final period in place.periods) {
      unawaited(_decode(period));
    }
    unawaited(_playFilm());
  }

  Future<void> _decode(TimeTravelPeriod period) async {
    final asset = period.imageAsset;
    if (asset == null) return;
    try {
      final data = await rootBundle.load(asset);
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
      final frame = await codec.getNextFrame();
      if (!mounted) {
        frame.image.dispose();
        return;
      }
      setState(() => _images[period.id] = frame.image);
    } on Object {
      // Missing or unreadable image: the illustrated fallback is shown.
    }
  }

  Future<void> _playFilm() async {
    final run = ++_run;
    setState(() {
      _exploring = false;
      _step = 0;
    });
    for (var i = 0; i < _steps.length; i++) {
      if (!mounted || run != _run) return;
      final step = _steps[i];
      final newPeriod = i == 0 || _steps[i - 1].periodIndex != step.periodIndex;
      setState(() => _step = i);
      if (newPeriod) {
        final lines = _steps.where((s) => s.periodIndex == step.periodIndex);
        _camera
          ..duration = _readingTime(lines.map((s) => s.text).join(' ')) * 1.15
          ..forward(from: 0);
      }
      await Future.wait([
        widget.voice.speak(step.text, _language),
        _pause(_readingTime(step.text)),
      ]);
    }
    if (mounted && run == _run) _explore(_place!.periods.length - 1);
  }

  Timer? _pauseTimer;
  Completer<void>? _pauseDone;

  /// A reading pause that skipping or closing the film can cut short.
  Future<void> _pause(Duration duration) {
    _cancelPause();
    final done = _pauseDone = Completer<void>();
    _pauseTimer = Timer(duration, () {
      if (!done.isCompleted) done.complete();
    });
    return done.future;
  }

  void _cancelPause() {
    _pauseTimer?.cancel();
    _pauseTimer = null;
    final done = _pauseDone;
    if (done != null && !done.isCompleted) done.complete();
    _pauseDone = null;
  }

  /// About 2.6 words a second, at least 3 s and at most 10 s a sentence.
  static Duration _readingTime(String text) {
    final words = text.split(RegExp(r'\s+')).length;
    final ms = (words * 385).clamp(3000, 10000);
    return Duration(milliseconds: ms);
  }

  void _explore(int periodIndex) {
    _run++;
    _cancelPause();
    unawaited(widget.voice.stop());
    _camera.stop();
    setState(() {
      _exploring = true;
      _selectedPeriod = periodIndex;
      _orientation = CameraOrientation.initial;
    });
  }

  @override
  void dispose() {
    _run++;
    _cancelPause();
    unawaited(widget.voice.stop());
    _camera.dispose();
    for (final image in _images.values) {
      image.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final place = _place;
    return Theme(
      data: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: widget.destination.accent,
        useMaterial3: true,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          title: Text(widget.destination.name),
          leading: IconButton(
            key: const Key('time-travel-close'),
            tooltip: localizations.closeFilm,
            icon: const Icon(Icons.close_rounded),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          actions: [
            if (place != null && !_exploring)
              TextButton.icon(
                key: const Key('time-travel-skip'),
                onPressed: () => _explore(place.periods.length - 1),
                icon: const Icon(Icons.threesixty_rounded),
                label: Text(localizations.skipToPanorama),
              ),
            if (place != null && _exploring)
              TextButton.icon(
                key: const Key('time-travel-replay'),
                onPressed: () => unawaited(_playFilm()),
                icon: const Icon(Icons.replay_rounded),
                label: Text(localizations.replayFilm),
              ),
          ],
        ),
        extendBodyBehindAppBar: true,
        body: place == null
            ? const Center(child: CircularProgressIndicator())
            : _exploring
            ? _buildExplore(place, localizations)
            : _buildFilm(place, localizations),
      ),
    );
  }

  /// The place's real photo, used for periods without an AI reconstruction.
  DestinationPhoto? get _photo =>
      NetworkMedia.enabled ? widget.destination.photo : null;

  Widget _photoImage(DestinationPhoto photo, Alignment alignment) {
    return Image.network(
      photo.imageUri.toString(),
      headers: NetworkMedia.headers,
      fit: BoxFit.cover,
      alignment: alignment,
      gaplessPlayback: true,
      errorBuilder: (context, error, stackTrace) =>
          _Fallback(accent: widget.destination.accent),
    );
  }

  String? _badgeFor(ui.Image? image, AppLocalizations localizations) {
    if (image != null) return localizations.aiReconstruction;
    final photo = _photo;
    return photo == null ? null : localizations.photoCredit(photo.credit);
  }

  Widget _buildFilm(TimeTravelPlace place, AppLocalizations localizations) {
    final step = _steps.isEmpty ? null : _steps[_step];
    final period = place.periods[step?.periodIndex ?? 0];
    final image = _images[period.id];
    return Stack(
      fit: StackFit.expand,
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 900),
          child: KeyedSubtree(
            key: ValueKey(period.id),
            child: AnimatedBuilder(
              animation: _camera,
              builder: (context, _) {
                final t = Curves.easeInOut.transform(_camera.value);
                final photo = _photo;
                if (image == null && photo != null) {
                  return ClipRect(
                    child: Transform.scale(
                      scale: 1.05 + 0.12 * t,
                      child: _photoImage(photo, Alignment(-0.6 + 1.2 * t, 0)),
                    ),
                  );
                }
                return image == null
                    ? _Fallback(accent: widget.destination.accent)
                    : ClipRect(
                        child: Transform.scale(
                          scale: 1.08 + 0.08 * t,
                          child: RawImage(
                            image: image,
                            fit: BoxFit.cover,
                            alignment: Alignment(-1 + 2 * t, 0),
                          ),
                        ),
                      );
              },
            ),
          ),
        ),
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0, 0.25, 0.6, 1],
              colors: [
                Color(0xAA000000),
                Color(0x00000000),
                Color(0x00000000),
                Color(0xDD000000),
              ],
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 64, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _PeriodTitle(
                  label: period.label(_language),
                  badge: _badgeFor(image, localizations),
                ),
                const Spacer(),
                if (step != null)
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: Text(
                      step.text,
                      key: ValueKey(_step),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        height: 1.35,
                        fontWeight: FontWeight.w600,
                        shadows: [Shadow(blurRadius: 10)],
                      ),
                    ),
                  ),
                const SizedBox(height: 18),
                LinearProgressIndicator(
                  value: _steps.isEmpty ? 0 : (_step + 1) / _steps.length,
                  color: Colors.white,
                  backgroundColor: Colors.white24,
                  minHeight: 3,
                  borderRadius: BorderRadius.circular(99),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExplore(TimeTravelPlace place, AppLocalizations localizations) {
    final period = place.periods[_selectedPeriod];
    final image = _images[period.id];
    return Stack(
      fit: StackFit.expand,
      children: [
        if (image != null)
          PanoramaViewer(
            key: ValueKey('panorama-${period.id}'),
            image: image,
            orientation: _orientation,
            onOrientationChanged: (value) =>
                setState(() => _orientation = value),
          )
        else if (_photo != null)
          InteractiveViewer(
            key: ValueKey('photo-${period.id}'),
            minScale: 1,
            maxScale: 4,
            child: SizedBox.expand(
              child: _photoImage(_photo!, Alignment.center),
            ),
          )
        else
          Stack(
            fit: StackFit.expand,
            children: [
              _Fallback(accent: widget.destination.accent),
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    localizations.panoramaNotGenerated,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 64, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _PeriodTitle(
                  label: period.label(_language),
                  badge: _badgeFor(image, localizations),
                ),
                if (image != null || _photo != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    localizations.dragToLookAround,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
                const Spacer(),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Text(
                      period.lines(_language).join(' '),
                      key: const Key('time-travel-period-story'),
                      style: const TextStyle(color: Colors.white, height: 1.35),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (var i = 0; i < place.periods.length; i++)
                      ChoiceChip(
                        key: Key('time-travel-period-${place.periods[i].id}'),
                        label: Text(place.periods[i].label(_language)),
                        selected: i == _selectedPeriod,
                        onSelected: (_) => setState(() {
                          _selectedPeriod = i;
                          _orientation = CameraOrientation.initial;
                        }),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PeriodTitle extends StatelessWidget {
  const _PeriodTitle({required this.label, this.badge});

  final String label;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.black54,
            borderRadius: BorderRadius.circular(99),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        if (badge != null)
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white54),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.auto_awesome_rounded,
                    size: 14,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    badge!,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback({required this.accent});

  final Color accent;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color.lerp(accent, Colors.black, 0.2)!, Colors.black],
        ),
      ),
      child: const Center(
        child: Icon(Icons.history_edu_rounded, size: 96, color: Colors.white24),
      ),
    );
  }
}
