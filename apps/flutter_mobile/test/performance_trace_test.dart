import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_mobile/core/performance/performance_trace.dart';
import 'package:flutter_mobile/features/experience/presentation/widgets/panorama_viewer.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';
import 'package:flutter_mobile/features/timeline/domain/timeline_selection_controller.dart';

void main() {
  tearDown(() => PerformanceTrace.setTestSink(null));

  test('span events share correlation and monotonic duration', () {
    final events = <PerformanceEvent>[];
    PerformanceTrace.setTestSink(events.add);

    final span = PerformanceTrace.startSpan(
      'test_operation',
      correlationId: 'test-correlation',
      fields: const {'asset_id': 'fixture'},
    );
    span.finish(fields: const {'result_count': 1});

    expect(events, hasLength(2));
    expect(events.map((event) => event.phase), ['start', 'end']);
    expect(
      events.every((event) => event.correlationId == 'test-correlation'),
      isTrue,
    );
    expect(
      events.last.monotonicMicroseconds,
      greaterThanOrEqualTo(events.first.monotonicMicroseconds),
    );
    expect(events.last.fields['duration_us'], isA<int>());
    expect(events.last.fields['outcome'], 'ok');
  });

  testWidgets('first usable panorama frame keeps load correlation', (
    tester,
  ) async {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    canvas.drawRect(
      const Rect.fromLTWH(0, 0, 8, 4),
      Paint()..color = Colors.blue,
    );
    final image = await recorder.endRecording().toImage(8, 4);
    addTearDown(image.dispose);
    final events = <PerformanceEvent>[];
    PerformanceTrace.setTestSink(events.add);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: PanoramaViewer(
            image: image,
            traceAssetId: 'fixture-panorama',
            traceCorrelationId: 'period-correlation',
            orientation: CameraOrientation.initial,
            onOrientationChanged: (_) {},
          ),
        ),
      ),
    );

    final frameEvents = events
        .where((event) => event.name == 'first_usable_panorama_frame')
        .toList();
    expect(frameEvents, hasLength(1));
    expect(frameEvents.single.phase, 'instant');
    expect(frameEvents.single.correlationId, 'period-correlation');
    expect(frameEvents.single.fields['asset_id'], 'fixture-panorama');

    await tester.pump();
    expect(
      events.where((event) => event.name == 'first_usable_panorama_frame'),
      hasLength(1),
    );
  });
}
