import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import '../../data/just_audio_narration_controller.dart';
import '../../domain/caption_cue.dart';
import '../../domain/narration_playback.dart';

class NarrationPanel extends StatefulWidget {
  const NarrationPanel({
    required this.assetPath,
    required this.captions,
    this.playbackController,
    this.tracePeriodId,
    super.key,
  });

  final String assetPath;
  final List<CaptionCue> captions;
  final NarrationPlaybackController? playbackController;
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

  String get _caption {
    if (_snapshot.processingState == NarrationProcessingState.completed) {
      return 'Narration complete.';
    }
    return widget.captions
            .where((cue) => cue.contains(_snapshot.position))
            .map((cue) => cue.text)
            .firstOrNull ??
        'No caption at this position.';
  }

  @override
  void initState() {
    super.initState();
    _ownsController = widget.playbackController == null;
    _controller =
        widget.playbackController ??
        JustAudioNarrationController(tracePeriodId: widget.tracePeriodId);
    _snapshot = _controller.current;
    _subscription = _controller.snapshots.listen((snapshot) {
      if (mounted) setState(() => _snapshot = snapshot);
    });
    WidgetsBinding.instance.addObserver(this);
    unawaited(_controller.initialize(widget.assetPath));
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
    return Semantics(
      key: const Key('transcript-toggle-semantics'),
      sortKey: const OrdinalSortKey(4.0, name: 'narration-actions'),
      child: TextButton.icon(
        key: const Key('transcript-toggle'),
        onPressed: () => setState(() => _showTranscript = !_showTranscript),
        icon: const Icon(Icons.subject_rounded),
        label: Text(_showTranscript ? 'Hide transcript' : 'Full transcript'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                    'Synthetic narration and captions',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'Bundled offline engineering audio. It describes no real place, historical period, or reconstruction.',
            ),
            const SizedBox(height: 14),
            if (loading) ...[
              const LinearProgressIndicator(),
              const SizedBox(height: 10),
              const Text('Loading verified local narration…'),
            ] else if (failed) ...[
              Semantics(
                liveRegion: true,
                child: Text(
                  _snapshot.errorMessage ?? 'Narration is unavailable.',
                  key: const Key('narration-error'),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ] else ...[
              Semantics(
                label: 'Narration position',
                value:
                    '${_formatDuration(_snapshot.position)} of ${_formatDuration(_snapshot.duration)}',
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
              const SizedBox(height: 10),
              Semantics(
                liveRegion: true,
                label: 'Current caption: $_caption',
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
                            ? 'Pause narration'
                            : completed
                            ? 'Replay narration'
                            : _snapshot.position > Duration.zero
                            ? 'Resume narration'
                            : 'Play narration',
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
                      tooltip: 'Back 5 seconds',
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
                      tooltip: 'Forward 5 seconds',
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
                'Full transcript',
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
