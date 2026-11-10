import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

typedef PerformanceEventSink = void Function(PerformanceEvent event);

@immutable
class PerformanceEvent {
  const PerformanceEvent({
    required this.name,
    required this.phase,
    required this.monotonicMicroseconds,
    required this.correlationId,
    required this.fields,
  });

  final String name;
  final String phase;
  final int monotonicMicroseconds;
  final String correlationId;
  final Map<String, Object?> fields;

  Map<String, Object?> toJson() => {
    'schema': 'tourguy.performance.v1',
    'event': name,
    'phase': phase,
    'monotonic_us': monotonicMicroseconds,
    'correlation_id': correlationId,
    ...fields,
  };
}

/// Opt-in profile instrumentation. Release builds always disable emission even
/// if the dart-define is supplied.
class PerformanceTrace {
  PerformanceTrace._();

  static const bool _requested = bool.fromEnvironment(
    'TOURGUY_PERF_TRACE',
    defaultValue: false,
  );
  static final Stopwatch _processClock = Stopwatch()..start();
  static int _nextId = 0;
  static PerformanceEventSink? _testSink;
  static bool _frameObserverInstalled = false;
  static int _frameCount = 0;
  static int _buildMicroseconds = 0;
  static int _rasterMicroseconds = 0;
  static int _totalMicroseconds = 0;
  static int _slowFrameCount = 0;
  static int _maxFrameMicroseconds = 0;

  static bool get enabled => _requested && !kReleaseMode;

  static String newCorrelationId(String prefix) =>
      '$prefix-${_processClock.elapsedMicroseconds}-${_nextId++}';

  static PerformanceSpan startSpan(
    String name, {
    String? correlationId,
    Map<String, Object?> fields = const {},
  }) {
    final id = correlationId ?? newCorrelationId(name);
    final active = enabled || _testSink != null;
    final task = enabled ? developer.TimelineTask(filterKey: 'tourguy') : null;
    if (task != null) {
      task.start(name, arguments: {'correlation_id': id, ...fields});
    }
    if (active) _emit(name, 'start', id, fields);
    return PerformanceSpan._(
      name: name,
      correlationId: id,
      startedAtMicroseconds: _processClock.elapsedMicroseconds,
      task: task,
      active: active,
    );
  }

  static void instant(
    String name, {
    required String correlationId,
    Map<String, Object?> fields = const {},
  }) {
    if (!enabled && _testSink == null) return;
    if (enabled) {
      developer.Timeline.instantSync(
        name,
        arguments: {'correlation_id': correlationId, ...fields},
      );
    }
    _emit(name, 'instant', correlationId, fields);
  }

  static void installFrameTimingObserver() {
    if (!enabled || _frameObserverInstalled) return;
    _frameObserverInstalled = true;
    SchedulerBinding.instance.addTimingsCallback(_recordFrameTimings);
  }

  static void _recordFrameTimings(List<FrameTiming> timings) {
    for (final timing in timings) {
      final total = timing.totalSpan.inMicroseconds;
      _frameCount++;
      _buildMicroseconds += timing.buildDuration.inMicroseconds;
      _rasterMicroseconds += timing.rasterDuration.inMicroseconds;
      _totalMicroseconds += total;
      if (total > 16667) _slowFrameCount++;
      if (total > _maxFrameMicroseconds) _maxFrameMicroseconds = total;
      if (_frameCount >= 60) {
        instant(
          'frame_timing_batch',
          correlationId: 'process-frames',
          fields: {
            'frame_count': _frameCount,
            'average_build_us': _buildMicroseconds ~/ _frameCount,
            'average_raster_us': _rasterMicroseconds ~/ _frameCount,
            'average_total_us': _totalMicroseconds ~/ _frameCount,
            'max_total_us': _maxFrameMicroseconds,
            'over_16_667_us': _slowFrameCount,
          },
        );
        _frameCount = 0;
        _buildMicroseconds = 0;
        _rasterMicroseconds = 0;
        _totalMicroseconds = 0;
        _slowFrameCount = 0;
        _maxFrameMicroseconds = 0;
      }
    }
  }

  @visibleForTesting
  static void setTestSink(PerformanceEventSink? sink) {
    _testSink = sink;
  }

  static void _emit(
    String name,
    String phase,
    String correlationId,
    Map<String, Object?> fields,
  ) {
    final event = PerformanceEvent(
      name: name,
      phase: phase,
      monotonicMicroseconds: _processClock.elapsedMicroseconds,
      correlationId: correlationId,
      fields: Map.unmodifiable(fields),
    );
    _testSink?.call(event);
    if (enabled) {
      debugPrint('TOURGUY_PERF ${jsonEncode(event.toJson())}');
    }
  }
}

class PerformanceSpan {
  PerformanceSpan._({
    required this.name,
    required this.correlationId,
    required this.startedAtMicroseconds,
    required this._task,
    required this._active,
  });

  final String name;
  final String correlationId;
  final int startedAtMicroseconds;
  final developer.TimelineTask? _task;
  final bool _active;
  bool _finished = false;

  void finish({String outcome = 'ok', Map<String, Object?> fields = const {}}) {
    if (_finished) return;
    _finished = true;
    final completedFields = {
      'outcome': outcome,
      'duration_us':
          PerformanceTrace._processClock.elapsedMicroseconds -
          startedAtMicroseconds,
      ...fields,
    };
    _task?.finish(arguments: completedFields);
    if (_active) {
      PerformanceTrace._emit(name, 'end', correlationId, completedFields);
    }
  }
}
