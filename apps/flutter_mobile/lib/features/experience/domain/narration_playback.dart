import 'package:flutter/widgets.dart';

enum NarrationProcessingState { idle, loading, ready, completed, error }

class NarrationPlaybackSnapshot {
  const NarrationPlaybackSnapshot({
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.isPlaying = false,
    this.processingState = NarrationProcessingState.idle,
    this.errorMessage,
  });

  final Duration position;
  final Duration duration;
  final bool isPlaying;
  final NarrationProcessingState processingState;
  final String? errorMessage;

  NarrationPlaybackSnapshot copyWith({
    Duration? position,
    Duration? duration,
    bool? isPlaying,
    NarrationProcessingState? processingState,
    String? errorMessage,
    bool clearError = false,
  }) {
    return NarrationPlaybackSnapshot(
      position: position ?? this.position,
      duration: duration ?? this.duration,
      isPlaying: isPlaying ?? this.isPlaying,
      processingState: processingState ?? this.processingState,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

abstract interface class NarrationPlaybackController {
  NarrationPlaybackSnapshot get current;
  Stream<NarrationPlaybackSnapshot> get snapshots;

  Future<void> initialize(String assetPath);
  Future<void> play();
  Future<void> pause();
  Future<void> seek(Duration position);
  Future<void> handleLifecycleState(AppLifecycleState state);
  Future<void> dispose();
}
