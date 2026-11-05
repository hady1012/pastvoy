import 'dart:async';

import 'package:flutter/material.dart';

import '../../domain/caption_cue.dart';

class NarrationPanel extends StatefulWidget {
  const NarrationPanel({required this.captions, super.key});

  final List<CaptionCue> captions;

  @override
  State<NarrationPanel> createState() => _NarrationPanelState();
}

class _NarrationPanelState extends State<NarrationPanel> {
  Timer? _timer;
  Duration _position = Duration.zero;
  bool _playing = false;
  bool _showTranscript = false;

  Duration get _duration => widget.captions.last.end;

  String get _caption =>
      widget.captions
          .where((cue) => cue.contains(_position))
          .map((cue) => cue.text)
          .firstOrNull ??
      'Captions appear here when the local timeline is playing.';

  void _togglePlayback() {
    if (_playing) {
      _timer?.cancel();
      setState(() => _playing = false);
      return;
    }
    if (_position >= _duration) _position = Duration.zero;
    setState(() => _playing = true);
    _timer = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (!mounted) return;
      final next = _position + const Duration(milliseconds: 250);
      if (next >= _duration) {
        _timer?.cancel();
        setState(() {
          _position = _duration;
          _playing = false;
        });
      } else {
        setState(() => _position = next);
      }
    });
  }

  void _restart() {
    _timer?.cancel();
    setState(() {
      _position = Duration.zero;
      _playing = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalMs = _duration.inMilliseconds;
    final progress = totalMs == 0 ? 0.0 : _position.inMilliseconds / totalMs;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.closed_caption_rounded,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Narration, captions, and transcript',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'This M3 foundation validates the bundled narration asset and demonstrates its caption timeline. Audible playback is not enabled yet.',
            ),
            const SizedBox(height: 14),
            LinearProgressIndicator(value: progress),
            const SizedBox(height: 12),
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
                FilledButton.tonalIcon(
                  key: const Key('caption-timeline-toggle'),
                  onPressed: _togglePlayback,
                  icon: Icon(_playing ? Icons.pause : Icons.play_arrow),
                  label: Text(_playing ? 'Pause timeline' : 'Play timeline'),
                ),
                OutlinedButton.icon(
                  onPressed: _restart,
                  icon: const Icon(Icons.replay_rounded),
                  label: const Text('Restart'),
                ),
                TextButton.icon(
                  key: const Key('transcript-toggle'),
                  onPressed: () =>
                      setState(() => _showTranscript = !_showTranscript),
                  icon: const Icon(Icons.subject_rounded),
                  label: Text(
                    _showTranscript ? 'Hide transcript' : 'Full transcript',
                  ),
                ),
              ],
            ),
            if (_showTranscript) ...[
              const Divider(height: 28),
              Text(
                'Full transcript',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(widget.captions.map((cue) => cue.text).join(' ')),
            ],
          ],
        ),
      ),
    );
  }
}
