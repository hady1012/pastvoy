import 'dart:async';

import 'package:flutter_mobile/features/timeline/domain/historical_timeline_models.dart';
import 'package:flutter_mobile/features/timeline/domain/timeline_selection_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import 'historical_timeline_models_test.dart' show buildTimelineSite;

class _ControlledLoader implements PanoramaTransitionLoader {
  final pending = <String, Completer<LoadedPanorama>>{};
  final requests = <String, PanoramaLoadRequest>{};
  final released = <String>[];

  @override
  Future<LoadedPanorama> load(
    PanoramaAsset asset,
    PanoramaLoadRequest request,
  ) {
    final completer = Completer<LoadedPanorama>();
    pending[asset.id] = completer;
    requests[asset.id] = request;
    return completer.future;
  }

  void succeed(String assetId) => pending[assetId]!.complete(
    LoadedPanorama(assetId: assetId, handle: Object()),
  );

  void fail(String assetId) => pending[assetId]!.completeError('load failed');

  @override
  Future<void> release(LoadedPanorama panorama) async {
    released.add(panorama.assetId);
  }
}

void main() {
  test('rejects invalid period selections', () async {
    final controller = TimelineSelectionController(
      site: buildTimelineSite(),
      loader: _ControlledLoader(),
    );
    await expectLater(
      controller.selectPeriod('missing'),
      throwsA(isA<TimelineSelectionException>()),
    );
  });

  test('preserves normalized camera orientation across periods', () async {
    final loader = _ControlledLoader();
    final controller = TimelineSelectionController(
      site: buildTimelineSite(),
      loader: loader,
    );
    controller.updateCamera(
      const CameraOrientation(
        yawDegrees: 450,
        pitchDegrees: 110,
        fieldOfViewDegrees: 10,
      ),
    );
    final selection = controller.selectPeriod('ancient');
    loader.succeed('ancient');
    await selection;
    expect(controller.state.selectedPeriodId, 'ancient');
    expect(controller.state.camera.yawDegrees, 90);
    expect(controller.state.camera.pitchDegrees, 90);
    expect(controller.state.camera.fieldOfViewDegrees, 20);
  });

  test(
    'rapid switching cancels stale transition and releases its asset',
    () async {
      final loader = _ControlledLoader();
      final controller = TimelineSelectionController(
        site: buildTimelineSite(),
        loader: loader,
      );
      final ancient = controller.selectPeriod('ancient');
      final modern = controller.selectPeriod('modern');
      loader.succeed('modern');
      await modern;
      loader.succeed('ancient');
      await ancient;

      expect(controller.state.selectedPeriodId, 'modern');
      expect(loader.requests['ancient']!.isCancelled, isTrue);
      expect(loader.requests['modern']!.isCancelled, isFalse);
      expect(loader.released, contains('ancient'));
    },
  );

  test('failed transition retains current panorama and camera', () async {
    final loader = _ControlledLoader();
    final controller = TimelineSelectionController(
      site: buildTimelineSite(),
      loader: loader,
    );
    final first = controller.selectPeriod('ancient');
    loader.succeed('ancient');
    await first;
    controller.updateCamera(
      const CameraOrientation(
        yawDegrees: 42,
        pitchDegrees: 8,
        fieldOfViewDegrees: 65,
      ),
    );

    final failed = controller.selectPeriod('classical');
    loader.fail('classical');
    await failed;

    expect(controller.state.selectedPeriodId, 'ancient');
    expect(controller.state.camera.yawDegrees, 42);
    expect(controller.state.status, TimelineTransitionStatus.failed);
    expect(loader.released, isEmpty);
  });

  test(
    'successful replacement releases the previous decoded panorama',
    () async {
      final loader = _ControlledLoader();
      final controller = TimelineSelectionController(
        site: buildTimelineSite(),
        loader: loader,
      );
      final first = controller.selectPeriod('ancient');
      loader.succeed('ancient');
      await first;
      final second = controller.selectPeriod('classical');
      loader.succeed('classical');
      await second;

      expect(loader.released, ['ancient']);
      expect(controller.state.selectedPeriodId, 'classical');
    },
  );
}
