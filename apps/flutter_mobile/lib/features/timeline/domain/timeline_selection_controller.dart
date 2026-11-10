import 'historical_timeline_models.dart';
import '../../../core/performance/performance_trace.dart';

class CameraOrientation {
  const CameraOrientation({
    required this.yawDegrees,
    required this.pitchDegrees,
    required this.fieldOfViewDegrees,
  });

  factory CameraOrientation.normalized({
    required double yawDegrees,
    required double pitchDegrees,
    required double fieldOfViewDegrees,
  }) {
    final yaw = ((yawDegrees % 360) + 360) % 360;
    return CameraOrientation(
      yawDegrees: yaw,
      pitchDegrees: pitchDegrees.clamp(-90, 90).toDouble(),
      fieldOfViewDegrees: fieldOfViewDegrees.clamp(20, 120).toDouble(),
    );
  }

  static const initial = CameraOrientation(
    yawDegrees: 0,
    pitchDegrees: 0,
    fieldOfViewDegrees: 75,
  );

  final double yawDegrees;
  final double pitchDegrees;
  final double fieldOfViewDegrees;
}

class LoadedPanorama {
  const LoadedPanorama({
    required this.assetId,
    required this.handle,
    this.correlationId,
  });

  final String assetId;
  final Object handle;
  final String? correlationId;
}

class PanoramaLoadRequest {
  PanoramaLoadRequest(this.id, {this.correlationId});

  final int id;
  final String? correlationId;
  bool _isCancelled = false;

  bool get isCancelled => _isCancelled;

  void cancel() => _isCancelled = true;
}

abstract interface class PanoramaTransitionLoader {
  /// Implementations must check [request.isCancelled] before expensive decode
  /// or allocation so only the current panorama and latest pending load live.
  Future<LoadedPanorama> load(PanoramaAsset asset, PanoramaLoadRequest request);

  Future<void> release(LoadedPanorama panorama);
}

enum TimelineTransitionStatus { idle, loading, failed }

class TimelineSelectionState {
  const TimelineSelectionState({
    required this.selectedPeriodId,
    required this.camera,
    required this.status,
    this.errorMessage,
  });

  final String? selectedPeriodId;
  final CameraOrientation camera;
  final TimelineTransitionStatus status;
  final String? errorMessage;
}

class TimelineSelectionException implements Exception {
  const TimelineSelectionException(this.message);

  final String message;

  @override
  String toString() => 'TimelineSelectionException: $message';
}

class TimelineSelectionController {
  TimelineSelectionController({
    required this.site,
    required this.loader,
    CameraOrientation initialCamera = CameraOrientation.initial,
  }) : _state = TimelineSelectionState(
         selectedPeriodId: null,
         camera: initialCamera,
         status: TimelineTransitionStatus.idle,
       );

  final HistoricalSite site;
  final PanoramaTransitionLoader loader;
  TimelineSelectionState _state;
  LoadedPanorama? _currentPanorama;
  PanoramaLoadRequest? _pendingRequest;
  int _transitionGeneration = 0;
  bool _disposed = false;

  TimelineSelectionState get state => _state;

  LoadedPanorama? get currentPanorama => _currentPanorama;

  List<HistoricalPeriod> get availablePeriods => List.unmodifiable(
    site.orderedPeriods.where(
      (period) =>
          period.isAvailableOffline &&
          site.reconstructionFor(period.id) != null,
    ),
  );

  void updateCamera(CameraOrientation camera) {
    _ensureActive();
    _state = TimelineSelectionState(
      selectedPeriodId: _state.selectedPeriodId,
      camera: CameraOrientation.normalized(
        yawDegrees: camera.yawDegrees,
        pitchDegrees: camera.pitchDegrees,
        fieldOfViewDegrees: camera.fieldOfViewDegrees,
      ),
      status: _state.status,
      errorMessage: _state.errorMessage,
    );
  }

  Future<void> selectPeriod(String periodId) async {
    _ensureActive();
    final period = site.periods
        .where((value) => value.id == periodId)
        .firstOrNull;
    final experience = site.reconstructionFor(periodId);
    if (period == null || experience == null) {
      throw TimelineSelectionException('Unknown timeline period: $periodId');
    }
    if (!period.isAvailableOffline) {
      throw TimelineSelectionException(
        'Timeline period is unavailable offline: $periodId',
      );
    }

    final correlationId = PerformanceTrace.newCorrelationId('period');
    final transitionSpan = PerformanceTrace.startSpan(
      'historical_period_transition',
      correlationId: correlationId,
      fields: {'target_period_id': periodId},
    );
    final generation = ++_transitionGeneration;
    _pendingRequest?.cancel();
    final request = PanoramaLoadRequest(
      generation,
      correlationId: correlationId,
    );
    _pendingRequest = request;
    _state = TimelineSelectionState(
      selectedPeriodId: _state.selectedPeriodId,
      camera: _state.camera,
      status: TimelineTransitionStatus.loading,
    );

    LoadedPanorama loaded;
    try {
      loaded = await loader.load(experience.panorama, request);
    } catch (error) {
      if (identical(_pendingRequest, request)) _pendingRequest = null;
      if (!request.isCancelled &&
          generation == _transitionGeneration &&
          !_disposed) {
        _state = TimelineSelectionState(
          selectedPeriodId: _state.selectedPeriodId,
          camera: _state.camera,
          status: TimelineTransitionStatus.failed,
          errorMessage: 'Could not load this historical period: $error',
        );
      }
      transitionSpan.finish(
        outcome: request.isCancelled ? 'cancelled' : 'failed',
      );
      return;
    }

    if (_disposed ||
        request.isCancelled ||
        generation != _transitionGeneration) {
      await loader.release(loaded);
      transitionSpan.finish(outcome: 'stale');
      return;
    }

    if (identical(_pendingRequest, request)) _pendingRequest = null;
    final previous = _currentPanorama;
    _currentPanorama = loaded;
    _state = TimelineSelectionState(
      selectedPeriodId: periodId,
      camera: _state.camera,
      status: TimelineTransitionStatus.idle,
    );
    PerformanceTrace.instant(
      'historical_period_decode_ready',
      correlationId: correlationId,
      fields: {'asset_id': loaded.assetId, 'period_id': periodId},
    );
    if (previous != null && !identical(previous, loaded)) {
      await loader.release(previous);
    }
    transitionSpan.finish(
      outcome: 'decode_ready',
      fields: {'asset_id': loaded.assetId},
    );
  }

  Future<void> dispose() async {
    if (_disposed) return;
    _disposed = true;
    _transitionGeneration++;
    _pendingRequest?.cancel();
    _pendingRequest = null;
    final current = _currentPanorama;
    _currentPanorama = null;
    if (current != null) await loader.release(current);
  }

  void _ensureActive() {
    if (_disposed) {
      throw const TimelineSelectionException(
        'Timeline controller is disposed.',
      );
    }
  }
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull {
    final iterator = this.iterator;
    return iterator.moveNext() ? iterator.current : null;
  }
}
