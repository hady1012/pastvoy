import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/media/network_media.dart';
import '../../../core/settings/app_settings.dart';
import '../../../l10n/app_localizations.dart';
import '../../discover/domain/destination.dart';
import '../../experience/presentation/widgets/panorama_viewer.dart';
import '../../timeline/domain/timeline_selection_controller.dart';
import '../data/time_travel_repository.dart';

/// Take Me Back: a short film through a place's history (slow camera moves,
/// spoken narration and subtitles) that ends in a 360° view of the real
/// place, where the visitor switches between the periods.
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
  const _FilmStep(this.periodIndex, this.text, this.recording);

  final int periodIndex;
  final String text;

  /// Bundled natural-voice recording of [text], if there is one.
  final String? recording;
}

class _TimeTravelScreenState extends State<TimeTravelScreen>
    with SingleTickerProviderStateMixin {
  TimeTravelPlace? _place;
  List<_FilmStep> _steps = const [];
  int _step = 0;
  bool _exploring = false;
  int _run = 0;
  int _selectedPeriod = 0;
  String? _voiceLanguage;
  bool _muted = false;
  bool _voiceMissing = false;
  final Map<String, ui.Image> _images = {};
  ui.Image? _panorama;
  CameraOrientation _orientation = CameraOrientation.initial;
  late final AnimationController _camera = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 8),
  );

  /// The narration language: the visitor's choice, else the app language.
  String get _language =>
      _voiceLanguage ??
      TimeTravelPeriod.narrationLanguage(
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
      _steps = _buildSteps(place);
    });
    for (final period in place.periods) {
      unawaited(_decodeAsset(period));
    }
    unawaited(_loadPanorama(place));
    unawaited(_playFilm());
  }

  List<_FilmStep> _buildSteps(TimeTravelPlace place) => [
    for (var i = 0; i < place.periods.length; i++)
      for (final (index, line) in place.periods[i].lines(_language).indexed)
        _FilmStep(i, line, place.periods[i].recordingFor(_language, index)),
  ];

  Future<void> _decodeAsset(TimeTravelPeriod period) async {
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
      // Missing or unreadable image: the real photo is shown instead.
    }
  }

  /// Loads the real panorama photograph so the 360° view can use it.
  Future<void> _loadPanorama(TimeTravelPlace place) async {
    final panorama = place.panorama;
    if (panorama == null || !NetworkMedia.enabled) return;
    final completer = Completer<ui.Image>();
    final stream = NetworkImage(
      panorama.imageUri.toString(),
      headers: NetworkMedia.headers,
    ).resolve(ImageConfiguration.empty);
    late final ImageStreamListener listener;
    listener = ImageStreamListener(
      (info, _) {
        if (!completer.isCompleted) completer.complete(info.image.clone());
        info.image.dispose();
        stream.removeListener(listener);
      },
      onError: (error, stackTrace) {
        if (!completer.isCompleted) completer.completeError(error);
        stream.removeListener(listener);
      },
    );
    stream.addListener(listener);
    try {
      final image = await completer.future;
      if (!mounted) {
        image.dispose();
        return;
      }
      setState(() => _panorama = image);
    } on Object {
      // No network: the 360° step falls back to the photo.
    }
  }

  Future<void> _playFilm() async {
    final run = ++_run;
    unawaited(widget.voice.stop());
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
          ..duration =
              _readingTime(lines.map((s) => s.text).join(' ')) * (1.15 / _rate)
          ..forward(from: 0);
      }
      await Future.wait([
        _say(step.text, recording: step.recording),
        _pause(_readingTime(step.text) * (1 / _rate)),
      ]);
    }
    if (mounted && run == _run) _explore(_place!.periods.length - 1);
  }

  /// The narration speed chosen in Settings.
  double get _rate => AppSettingsScope.settingsOf(context).narrationRate;

  Future<void> _say(String text, {String? recording}) async {
    if (_muted) return;
    final outcome = await widget.voice.speak(
      text,
      _language,
      rate: _rate,
      recording: recording,
    );
    if (!mounted) return;
    final missing = outcome == NarrationOutcome.missingLanguage;
    if (missing != _voiceMissing) setState(() => _voiceMissing = missing);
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

  void _chooseVoice(String language) {
    final place = _place;
    if (place == null) return;
    setState(() {
      _voiceLanguage = language;
      _voiceMissing = false;
      _steps = _buildSteps(place);
    });
    unawaited(_playFilm());
  }

  void _toggleMute() {
    setState(() => _muted = !_muted);
    if (_muted) unawaited(widget.voice.stop());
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
    _panorama?.dispose();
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
        body: place == null
            ? const Center(child: CircularProgressIndicator())
            : Stack(
                fit: StackFit.expand,
                children: [
                  if (_exploring)
                    _buildExplore(place, localizations)
                  else
                    _buildFilm(place, localizations),
                  SafeArea(child: _buildTopBar(place, localizations)),
                ],
              ),
      ),
    );
  }

  Widget _buildTopBar(TimeTravelPlace place, AppLocalizations localizations) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!_exploring) ...[
            _StoryProgress(count: _steps.length, current: _step),
            const SizedBox(height: 10),
          ],
          Row(
            children: [
              _GlassIconButton(
                key: const Key('time-travel-close'),
                tooltip: localizations.closeFilm,
                icon: Icons.close_rounded,
                onPressed: () => Navigator.of(context).maybePop(),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.destination.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    shadows: [Shadow(blurRadius: 8)],
                  ),
                ),
              ),
              _GlassIconButton(
                key: const Key('time-travel-mute'),
                tooltip: _muted
                    ? localizations.narrationSoundOn
                    : localizations.narrationSoundOff,
                icon: _muted
                    ? Icons.volume_off_rounded
                    : Icons.volume_up_rounded,
                onPressed: _toggleMute,
              ),
              const SizedBox(width: 8),
              _VoiceLanguageButton(
                selected: _language,
                tooltip: localizations.narrationVoice,
                onSelected: _chooseVoice,
              ),
            ],
          ),
          if (_voiceMissing && !_muted) ...[
            const SizedBox(height: 10),
            _Glass(
              child: Row(
                children: [
                  const Icon(Icons.record_voice_over_rounded, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      localizations.narrationVoiceMissing(
                        TimeTravelPeriod.languageNames[_language] ?? _language,
                      ),
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                  TextButton(
                    key: const Key('time-travel-install-voice'),
                    onPressed: () => widget.voice.openVoiceInstaller(),
                    child: Text(localizations.installVoice),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// The photo for a period: its historical image, else the place's photo.
  DestinationPhoto? _periodPhoto(TimeTravelPeriod period) {
    if (!NetworkMedia.enabled) return null;
    return period.historicImage ?? widget.destination.photo;
  }

  /// Film backdrop: AI image, else panorama (last period), else period photo.
  Widget _backdrop(int periodIndex, double t) {
    final place = _place!;
    final period = place.periods[periodIndex];
    final image = _images[period.id];
    final isToday = periodIndex == place.periods.length - 1;
    final panorama = _panorama;
    if (image != null || (isToday && panorama != null)) {
      return RawImage(
        image: image ?? panorama,
        fit: BoxFit.cover,
        alignment: Alignment(-1 + 2 * t, 0),
      );
    }
    final photo = _periodPhoto(period);
    if (photo != null) {
      return Image.network(
        photo.imageUri.toString(),
        key: ValueKey(photo.commonsFile),
        headers: NetworkMedia.headers,
        fit: BoxFit.cover,
        alignment: Alignment(-0.6 + 1.2 * t, 0),
        gaplessPlayback: true,
        errorBuilder: (context, error, stackTrace) =>
            _Fallback(accent: widget.destination.accent),
      );
    }
    return _Fallback(accent: widget.destination.accent);
  }

  Widget _buildFilm(TimeTravelPlace place, AppLocalizations localizations) {
    final step = _steps.isEmpty ? null : _steps[_step];
    final periodIndex = step?.periodIndex ?? 0;
    final period = place.periods[periodIndex];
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
                return ClipRect(
                  child: Transform.scale(
                    scale: 1.06 + 0.1 * t,
                    child: _backdrop(periodIndex, t),
                  ),
                );
              },
            ),
          ),
        ),
        const _Scrim(),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _PeriodChip(label: period.label(_language)),
                const SizedBox(height: 14),
                if (step != null &&
                    AppSettingsScope.settingsOf(context).captionsEnabled)
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: Text(
                      step.text,
                      key: ValueKey('$_language-$_step'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        height: 1.35,
                        fontWeight: FontWeight.w700,
                        shadows: [Shadow(blurRadius: 12)],
                      ),
                    ),
                  ),
                const SizedBox(height: 18),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: _GlassPill(
                    key: const Key('time-travel-skip'),
                    icon: Icons.threesixty_rounded,
                    label: localizations.skipToPanorama,
                    onPressed: () => _explore(place.periods.length - 1),
                  ),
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
    final aiImage = _images[period.id];
    final panorama = _panorama;
    final real = place.panorama;
    final Widget view;
    final String? credit;
    var is360 = false;
    if (aiImage != null) {
      view = PanoramaViewer(
        key: ValueKey('panorama-ai-${period.id}'),
        image: aiImage,
        orientation: _orientation,
        onOrientationChanged: (value) => setState(() => _orientation = value),
      );
      credit = localizations.aiReconstruction;
      is360 = true;
    } else if (panorama != null &&
        real != null &&
        _selectedPeriod == place.periods.length - 1) {
      view = real.mode == PanoramaMode.sphere
          ? PanoramaViewer(
              key: const ValueKey('panorama-real'),
              image: panorama,
              orientation: _orientation,
              onOrientationChanged: (value) =>
                  setState(() => _orientation = value),
            )
          : _WidePanorama(
              key: const ValueKey('panorama-wide'),
              image: panorama,
              wraps: real.mode == PanoramaMode.ring,
            );
      credit = localizations.photoCredit(real.credit);
      is360 = real.isFull360;
    } else if (_periodPhoto(period) != null) {
      view = InteractiveViewer(
        key: ValueKey('photo-${period.id}'),
        minScale: 1,
        maxScale: 4,
        child: SizedBox.expand(child: _backdrop(_selectedPeriod, 0.5)),
      );
      credit = localizations.photoCredit(_periodPhoto(period)!.credit);
    } else {
      view = Stack(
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
      );
      credit = null;
    }
    return Stack(
      fit: StackFit.expand,
      children: [
        view,
        const IgnorePointer(child: _Scrim(light: true)),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _PeriodChip(label: period.label(_language)),
                    if (is360)
                      _PeriodChip(
                        label: localizations.view360,
                        icon: Icons.threesixty_rounded,
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  localizations.dragToLookAround,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 14),
                _Glass(
                  padding: const EdgeInsets.all(6),
                  child: Row(
                    children: [
                      for (var i = 0; i < place.periods.length; i++)
                        Expanded(
                          child: _PeriodTab(
                            key: Key(
                              'time-travel-period-${place.periods[i].id}',
                            ),
                            label: place.periods[i].label(_language),
                            selected: i == _selectedPeriod,
                            onTap: () => setState(() {
                              _selectedPeriod = i;
                              _orientation = CameraOrientation.initial;
                            }),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        credit ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    _GlassPill(
                      key: const Key('time-travel-replay'),
                      icon: Icons.replay_rounded,
                      label: localizations.replayFilm,
                      onPressed: () => unawaited(_playFilm()),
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

/// A wide panorama you drag sideways; a full 360° ring wraps around.
class _WidePanorama extends StatefulWidget {
  const _WidePanorama({required this.image, required this.wraps, super.key});

  final ui.Image image;
  final bool wraps;

  @override
  State<_WidePanorama> createState() => _WidePanoramaState();
}

class _WidePanoramaState extends State<_WidePanorama> {
  double _offset = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        final width = widget.image.width * height / widget.image.height;
        final maxOffset = (width - constraints.maxWidth).clamp(0.0, width);
        return GestureDetector(
          dragStartBehavior: DragStartBehavior.down,
          onHorizontalDragUpdate: (details) => setState(() {
            _offset -= details.delta.dx;
            if (!widget.wraps) _offset = _offset.clamp(0.0, maxOffset);
          }),
          child: ClipRect(
            child: CustomPaint(
              size: Size.infinite,
              painter: _WidePanoramaPainter(
                image: widget.image,
                offset: _offset,
                drawWidth: width,
                wraps: widget.wraps,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _WidePanoramaPainter extends CustomPainter {
  const _WidePanoramaPainter({
    required this.image,
    required this.offset,
    required this.drawWidth,
    required this.wraps,
  });

  final ui.Image image;
  final double offset;
  final double drawWidth;
  final bool wraps;

  @override
  void paint(Canvas canvas, Size size) {
    final source = Rect.fromLTWH(
      0,
      0,
      image.width.toDouble(),
      image.height.toDouble(),
    );
    final paint = Paint()..filterQuality = FilterQuality.medium;
    var start = -(wraps ? offset % drawWidth : offset);
    if (wraps && start > 0) start -= drawWidth;
    for (var x = start; x < size.width; x += drawWidth) {
      canvas.drawImageRect(
        image,
        source,
        Rect.fromLTWH(x, 0, drawWidth, size.height),
        paint,
      );
      if (!wraps) break;
    }
  }

  @override
  bool shouldRepaint(_WidePanoramaPainter old) =>
      old.offset != offset || old.image != image || old.drawWidth != drawWidth;
}

/// Story-style progress: one thin bar per narrated sentence.
class _StoryProgress extends StatelessWidget {
  const _StoryProgress({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < count; i++) ...[
          if (i > 0) const SizedBox(width: 4),
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 3,
              decoration: BoxDecoration(
                color: i <= current ? Colors.white : Colors.white30,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Frosted glass surface used for the floating controls.
class _Glass extends StatelessWidget {
  const _Glass({
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    this.radius = 22,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(30),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: Colors.white.withAlpha(46)),
          ),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  const _GlassIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    super.key,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return _Glass(
      padding: EdgeInsets.zero,
      radius: 99,
      child: IconButton(
        tooltip: tooltip,
        icon: Icon(icon, color: Colors.white),
        onPressed: onPressed,
      ),
    );
  }
}

class _GlassPill extends StatelessWidget {
  const _GlassPill({
    required this.icon,
    required this.label,
    required this.onPressed,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return _Glass(
      padding: EdgeInsets.zero,
      radius: 99,
      child: TextButton.icon(
        style: TextButton.styleFrom(
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
    );
  }
}

class _VoiceLanguageButton extends StatelessWidget {
  const _VoiceLanguageButton({
    required this.selected,
    required this.tooltip,
    required this.onSelected,
  });

  final String selected;
  final String tooltip;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return _Glass(
      padding: EdgeInsets.zero,
      radius: 99,
      child: PopupMenuButton<String>(
        key: const Key('time-travel-voice-language'),
        tooltip: tooltip,
        initialValue: selected,
        onSelected: onSelected,
        itemBuilder: (context) => [
          for (final entry in TimeTravelPeriod.languageNames.entries)
            PopupMenuItem(
              key: Key('voice-language-${entry.key}'),
              value: entry.key,
              child: Text(entry.value),
            ),
        ],
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.record_voice_over_rounded,
                size: 18,
                color: Colors.white,
              ),
              const SizedBox(width: 6),
              Text(
                selected.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PeriodChip extends StatelessWidget {
  const _PeriodChip({required this.label, this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return _Glass(
      radius: 99,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 15, color: Colors.white),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PeriodTab extends StatelessWidget {
  const _PeriodTab({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 2),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: selected ? Colors.black : Colors.white,
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}

class _Scrim extends StatelessWidget {
  const _Scrim({this.light = false});

  final bool light;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0, 0.22, 0.55, 1],
          colors: [
            const Color(0x99000000),
            const Color(0x00000000),
            const Color(0x00000000),
            Color(light ? 0xB3000000 : 0xE6000000),
          ],
        ),
      ),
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
