import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import '../../../../core/lock/app_lock_controller.dart';
import '../../../../core/settings/app_settings.dart';
import '../../data/just_audio_narration_controller.dart';
import '../../domain/caption_cue.dart';
import '../../domain/narration_playback.dart';
import '../../../../l10n/app_localizations.dart';

class NarrationPanel extends StatefulWidget {
  const NarrationPanel({
    required this.assetPath,
    required this.captions,
    this.playbackController,
    this.createPlaybackController,
    this.tracePeriodId,
    super.key,
  });

  final String assetPath;
  final List<CaptionCue> captions;
  final NarrationPlaybackController? playbackController;
  final NarrationPlaybackController Function()? createPlaybackController;
  final String? tracePeriodId;

  @override
  State<NarrationPanel> createState() => _NarrationPanelState();
}

class _NarrationPanelState extends State<NarrationPanel>
    with WidgetsBindingObserver {
  late final NarrationPlaybackController _controller;
  late final bool _ownsController;
  late NarrationPlaybackSnapshot _snapshot;
  StreamSubscription<NarrationPlaybackSnapshot>? _subscription;
  bool _showTranscript = false;
  bool _appliedPreferences = false;
  bool _wasLocked = false;

  String get _caption {
    final localizations = AppLocalizations.of(context);
    if (_snapshot.processingState == NarrationProcessingState.completed) {
      return localizations.narrationComplete;
    }
    return widget.captions
            .where((cue) => cue.contains(_snapshot.position))
            .map((cue) => cue.text)
            .firstOrNull ??
        localizations.noCaptionAtPosition;
  }

  @override
  void initState() {
    super.initState();
    _ownsController = widget.playbackController == null;
    _controller =
        widget.playbackController ??
        widget.createPlaybackController?.call() ??
        JustAudioNarrationController(tracePeriodId: widget.tracePeriodId);
    _snapshot = _controller.current;
    _subscription = _controller.snapshots.listen((snapshot) {
      if (mounted) setState(() => _snapshot = snapshot);
    });
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Auto-lock: stop audio when the app locks. Unlocking does not resume it;
    // the user presses play again.
    final locked = AppLockScope.isLockedOf(context);
    if (locked && !_wasLocked && _controller.current.isPlaying) {
      unawaited(_controller.pause());
    }
    _wasLocked = locked;
    if (_appliedPreferences) return;
    _appliedPreferences = true;
    final settings = AppSettingsScope.settingsOf(context);
    _showTranscript = settings.transcriptByDefault;
    unawaited(_initialize(autoplay: settings.narrationAutoplay));
  }

  Future<void> _initialize({required bool autoplay}) async {
    await _controller.initialize(widget.assetPath);
    if (!mounted || !autoplay) return;
    if (_controller.current.processingState == NarrationProcessingState.ready &&
        !_controller.current.isPlaying) {
      await _controller.play();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    unawaited(_controller.handleLifecycleState(state));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_subscription?.cancel());
    if (_ownsController) unawaited(_controller.dispose());
    super.dispose();
  }

  Future<void> _togglePlayback() async {
    if (_snapshot.isPlaying) {
      await _controller.pause();
    } else {
      await _controller.play();
    }
  }

  Future<void> _seekBy(Duration offset) async {
    await _controller.seek(_snapshot.position + offset);
  }

  Widget _buildTranscriptButton() {
    final localizations = AppLocalizations.of(context);
    return Semantics(
      key: const Key('transcript-toggle-semantics'),
      sortKey: const OrdinalSortKey(4.0, name: 'narration-actions'),
      child: TextButton.icon(
        key: const Key('transcript-toggle'),
        onPressed: () => setState(() => _showTranscript = !_showTranscript),
        icon: const Icon(Icons.subject_rounded),
        label: Text(
          _showTranscript
              ? localizations.hideTranscript
              : localizations.fullTranscript,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final durationMs = _snapshot.duration.inMilliseconds;
    final positionMs = _snapshot.position.inMilliseconds.clamp(0, durationMs);
    final loading =
        _snapshot.processingState == NarrationProcessingState.loading ||
        _snapshot.processingState == NarrationProcessingState.idle;
    final failed = _snapshot.processingState == NarrationProcessingState.error;
    final completed =
        _snapshot.processingState == NarrationProcessingState.completed;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.graphic_eq_rounded,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    localizations.syntheticNarrationAndCaptions,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(localizations.syntheticNarrationDisclosure),
            const SizedBox(height: 14),
            if (loading) ...[
              const LinearProgressIndicator(),
              const SizedBox(height: 10),
              Text(localizations.loadingVerifiedNarration),
            ] else if (failed) ...[
              Semantics(
                liveRegion: true,
                child: Text(
                  localizations.narrationUnavailable,
                  key: const Key('narration-error'),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ] else ...[
              Semantics(
                label: localizations.narrationPositionSemantics,
                value: localizations.narrationPositionValue(
                  _formatDuration(_snapshot.position),
                  _formatDuration(_snapshot.duration),
                ),
                child: Slider(
                  key: const Key('narration-seek'),
                  value: positionMs.toDouble(),
                  max: durationMs.toDouble().clamp(1, double.infinity),
                  onChanged: (value) => unawaited(
                    _controller.seek(Duration(milliseconds: value.round())),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_formatDuration(_snapshot.position)),
                  Text(_formatDuration(_snapshot.duration)),
                ],
              ),
              if (AppSettingsScope.settingsOf(context).captionsEnabled) ...[
                const SizedBox(height: 10),
                Semantics(
                  liveRegion: true,
                  label: localizations.currentCaptionSemantics(_caption),
                  child: Container(
                    key: const Key('current-caption'),
                    width: double.infinity,
                    constraints: const BoxConstraints(minHeight: 72),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.inverseSurface,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      _caption,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onInverseSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Semantics(
                    key: const Key('narration-toggle-semantics'),
                    sortKey: const OrdinalSortKey(
                      1.0,
                      name: 'narration-actions',
                    ),
                    child: FilledButton.icon(
                      key: const Key('narration-toggle'),
                      onPressed: _togglePlayback,
                      icon: Icon(
                        _snapshot.isPlaying
                            ? Icons.pause_rounded
                            : completed
                            ? Icons.replay_rounded
                            : Icons.play_arrow_rounded,
                      ),
                      label: Text(
                        _snapshot.isPlaying
                            ? localizations.pauseNarration
                            : completed
                            ? localizations.replayNarration
                            : _snapshot.position > Duration.zero
                            ? localizations.resumeNarration
                            : localizations.playNarration,
                      ),
                    ),
                  ),
                  Semantics(
                    key: const Key('narration-back-semantics'),
                    sortKey: const OrdinalSortKey(
                      2.0,
                      name: 'narration-actions',
                    ),
                    child: IconButton.outlined(
                      tooltip: localizations.backFiveSeconds,
                      onPressed: () => _seekBy(const Duration(seconds: -5)),
                      icon: const Icon(Icons.replay_5_rounded),
                    ),
                  ),
                  Semantics(
                    key: const Key('narration-forward-semantics'),
                    sortKey: const OrdinalSortKey(
                      3.0,
                      name: 'narration-actions',
                    ),
                    child: IconButton.outlined(
                      tooltip: localizations.forwardFiveSeconds,
                      onPressed: () => _seekBy(const Duration(seconds: 5)),
                      icon: const Icon(Icons.forward_5_rounded),
                    ),
                  ),
                  _buildTranscriptButton(),
                ],
              ),
            ],
            if (loading || failed) ...[
              const SizedBox(height: 8),
              _buildTranscriptButton(),
            ],
            if (_showTranscript) ...[
              const Divider(height: 28),
              Text(
                localizations.fullTranscript,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              SelectableText(
                widget.captions.map((cue) => cue.text).join(' '),
                key: const Key('full-transcript'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

String _formatDuration(Duration duration) {
  final minutes = duration.inMinutes;
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}
