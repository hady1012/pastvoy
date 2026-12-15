import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_mobile/features/experience/domain/narration_playback.dart';

class FakeNarrationController implements NarrationPlaybackController {
  FakeNarrationController({this.failInitialization = false});

  final bool failInitialization;
  final initializedAssets = <String>[];
  final _controller = StreamController<NarrationPlaybackSnapshot>.broadcast(
    sync: true,
  );
  final lifecycleStates = <AppLifecycleState>[];
  bool _resumeAfterLifecycle = false;
  NarrationPlaybackSnapshot _current = const NarrationPlaybackSnapshot();

  @override
  NarrationPlaybackSnapshot get current => _current;

  @override
  Stream<NarrationPlaybackSnapshot> get snapshots => _controller.stream;

  @override
  Future<void> initialize(String assetPath) async {
    initializedAssets.add(assetPath);
    if (failInitialization) {
      _emit(
        const NarrationPlaybackSnapshot(
          processingState: NarrationProcessingState.error,
          errorMessage: 'Synthetic audio failed to load.',
        ),
      );
      return;
    }
    _emit(
      const NarrationPlaybackSnapshot(
        duration: Duration(seconds: 17),
        processingState: NarrationProcessingState.ready,
      ),
    );
  }

  @override
  Future<void> play() async {
    var position = _current.position;
    if (_current.processingState == NarrationProcessingState.completed) {
      position = Duration.zero;
    }
    _emit(
      _current.copyWith(
        position: position,
        isPlaying: true,
        processingState: NarrationProcessingState.ready,
      ),
    );
  }

  @override
  Future<void> pause() async {
    _emit(_current.copyWith(isPlaying: false));
  }

  @override
  Future<void> seek(Duration position) async {
    final clamped = position < Duration.zero
        ? Duration.zero
        : position > _current.duration
        ? _current.duration
        : position;
    _emit(_current.copyWith(position: clamped));
  }

  void advance(Duration position) {
    _emit(_current.copyWith(position: position));
  }

  void complete() {
    _emit(
      _current.copyWith(
        position: _current.duration,
        isPlaying: false,
        processingState: NarrationProcessingState.completed,
      ),
    );
  }

  @override
  Future<void> handleLifecycleState(AppLifecycleState state) async {
    lifecycleStates.add(state);
    if (state == AppLifecycleState.paused && _current.isPlaying) {
      _resumeAfterLifecycle = true;
      await pause();
    } else if (state == AppLifecycleState.resumed && _resumeAfterLifecycle) {
      _resumeAfterLifecycle = false;
      await play();
    }
  }

  void _emit(NarrationPlaybackSnapshot snapshot) {
    _current = snapshot;
    _controller.add(snapshot);
  }

  @override
  Future<void> dispose() => _controller.close();
}
