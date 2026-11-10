import 'dart:async';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/widgets.dart';
import 'package:just_audio/just_audio.dart';

import '../../../core/performance/performance_trace.dart';
import '../domain/narration_playback.dart';

class JustAudioNarrationController implements NarrationPlaybackController {
  JustAudioNarrationController({AudioPlayer? player, this.tracePeriodId})
    : _player = player ?? AudioPlayer(handleInterruptions: true),
      _correlationId = PerformanceTrace.newCorrelationId('audio');

  final AudioPlayer _player;
  final String? tracePeriodId;
  final String _correlationId;
  final _snapshotController =
      StreamController<NarrationPlaybackSnapshot>.broadcast();
  final _subscriptions = <StreamSubscription<dynamic>>[];
  NarrationPlaybackSnapshot _current = const NarrationPlaybackSnapshot();
  bool _resumeAfterLifecycle = false;
  bool _disposed = false;

  @override
  NarrationPlaybackSnapshot get current => _current;

  @override
  Stream<NarrationPlaybackSnapshot> get snapshots => _snapshotController.stream;

  @override
  Future<void> initialize(String assetPath) async {
    final span = PerformanceTrace.startSpan(
      'audio_initialization',
      correlationId: _correlationId,
      fields: {if (tracePeriodId != null) 'period_id': tracePeriodId},
    );
    _emit(
      _current.copyWith(
        processingState: NarrationProcessingState.loading,
        clearError: true,
      ),
    );
    try {
      final session = await AudioSession.instance;
      await session.configure(AudioSessionConfiguration.speech());
      _listenToPlayer(session);
      final duration = await _player.setAsset(assetPath);
      _emit(
        _current.copyWith(
          duration: duration ?? Duration.zero,
          processingState: NarrationProcessingState.ready,
          clearError: true,
        ),
      );
      span.finish(
        fields: {'duration_ms': (duration ?? Duration.zero).inMilliseconds},
      );
    } on PlayerException catch (error) {
      span.finish(outcome: 'failed');
      _setError('Audio could not be loaded (${error.code}).');
    } on PlayerInterruptedException {
      span.finish(outcome: 'interrupted');
      _setError('Audio loading was interrupted.');
    } catch (_) {
      span.finish(outcome: 'failed');
      _setError('Audio could not be loaded.');
    }
  }

  void _listenToPlayer(AudioSession session) {
    if (_subscriptions.isNotEmpty) return;
    _subscriptions.addAll([
      _player.positionStream.listen((position) {
        _emit(_current.copyWith(position: position));
      }),
      _player.durationStream.listen((duration) {
        if (duration != null) {
          _emit(_current.copyWith(duration: duration));
        }
      }),
      _player.playerStateStream.listen((state) {
        final completed = state.processingState == ProcessingState.completed;
        _emit(
          _current.copyWith(
            isPlaying: completed ? false : state.playing,
            processingState: completed
                ? NarrationProcessingState.completed
                : _mapProcessingState(state.processingState),
          ),
        );
        if (completed) unawaited(_player.pause());
      }),
      _player.errorStream.listen((error) {
        _setError('Audio playback failed (${error.code}).');
      }),
      session.becomingNoisyEventStream.listen((_) {
        _resumeAfterLifecycle = false;
        unawaited(pause());
      }),
    ]);
  }

  NarrationProcessingState _mapProcessingState(ProcessingState state) {
    return switch (state) {
      ProcessingState.idle => NarrationProcessingState.idle,
      ProcessingState.loading ||
      ProcessingState.buffering => NarrationProcessingState.loading,
      ProcessingState.ready => NarrationProcessingState.ready,
      ProcessingState.completed => NarrationProcessingState.completed,
    };
  }

  @override
  Future<void> play() async {
    if (_current.processingState == NarrationProcessingState.error ||
        _current.processingState == NarrationProcessingState.loading ||
        _current.processingState == NarrationProcessingState.idle) {
      return;
    }
    if (_current.processingState == NarrationProcessingState.completed ||
        (_current.duration > Duration.zero &&
            _current.position >= _current.duration)) {
      await _player.seek(Duration.zero);
    }
    unawaited(
      _player.play().catchError((Object _) {
        _setError('Audio playback failed.');
      }),
    );
  }

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> seek(Duration position) async {
    final upper = _current.duration;
    final clamped = position < Duration.zero
        ? Duration.zero
        : upper > Duration.zero && position > upper
        ? upper
        : position;
    await _player.seek(clamped);
  }

  @override
  Future<void> handleLifecycleState(AppLifecycleState state) async {
    switch (state) {
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        if (_current.isPlaying) {
          _resumeAfterLifecycle = true;
          await pause();
        }
      case AppLifecycleState.resumed:
        if (_resumeAfterLifecycle) {
          _resumeAfterLifecycle = false;
          await play();
        }
    }
  }

  void _setError(String message) {
    _emit(
      _current.copyWith(
        isPlaying: false,
        processingState: NarrationProcessingState.error,
        errorMessage: message,
      ),
    );
  }

  void _emit(NarrationPlaybackSnapshot snapshot) {
    if (_disposed) return;
    _current = snapshot;
    _snapshotController.add(snapshot);
  }

  @override
  Future<void> dispose() async {
    if (_disposed) return;
    final span = PerformanceTrace.startSpan(
      'audio_cleanup',
      correlationId: _correlationId,
      fields: {if (tracePeriodId != null) 'period_id': tracePeriodId},
    );
    _disposed = true;
    var cleanupFailed = false;
    try {
      for (final subscription in _subscriptions) {
        await subscription.cancel();
      }
      await _player.dispose();
    } catch (_) {
      cleanupFailed = true;
    } finally {
      await _snapshotController.close();
      span.finish(outcome: cleanupFailed ? 'failed' : 'success');
    }
  }
}
