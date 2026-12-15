import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';
import 'package:flutter_mobile/features/experience/data/bundled_content_pack_repository.dart';
import 'package:flutter_mobile/features/experience/presentation/take_me_back_screen.dart';
import 'package:flutter_mobile/features/experience/presentation/widgets/panorama_viewer.dart';
import 'package:flutter_mobile/features/timeline/domain/historical_timeline_models.dart';
import 'package:flutter_mobile/features/timeline/domain/timeline_selection_controller.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';

class _TestLoader implements PanoramaTransitionLoader {
  _TestLoader({this.failAssetId, this.delays = const {}});

  final String? failAssetId;
  final Map<String, Duration> delays;
  final released = <String>[];
  final _images = <String, List<ui.Image>>{};

  Future<void> prepare(WidgetTester tester) async {
    if (_images.isNotEmpty) return;
    await tester.runAsync(() async {
      for (final entry in {
        'panorama-4k': Colors.teal,
        'panorama-period-b': Colors.deepPurple,
      }.entries) {
        final images = <ui.Image>[];
        for (var index = 0; index < 4; index++) {
          final recorder = ui.PictureRecorder();
          final canvas = Canvas(recorder);
          canvas.drawColor(entry.value, BlendMode.src);
          final picture = recorder.endRecording();
          images.add(await picture.toImage(64, 32));
          picture.dispose();
        }
        _images[entry.key] = images;
      }
    });
  }

  void disposeUnused() {
    for (final images in _images.values) {
      for (final image in images) {
        image.dispose();
      }
      images.clear();
    }
  }

  @override
  Future<LoadedPanorama> load(
    PanoramaAsset asset,
    PanoramaLoadRequest request,
  ) async {
    await Future<void>.delayed(delays[asset.id] ?? Duration.zero);
    if (request.isCancelled) throw StateError('Cancelled test load.');
    if (asset.id == failAssetId) throw StateError('Injected load failure.');
    final image = _images[asset.id]!.removeAt(0);
    if (request.isCancelled) {
      image.dispose();
      throw StateError('Cancelled test load.');
    }
    return LoadedPanorama(assetId: asset.id, handle: image);
  }

  @override
  Future<void> release(LoadedPanorama panorama) async {
    released.add(panorama.assetId);
    final image = panorama.handle;
    if (image is ui.Image) image.dispose();
  }
}

Future<void> _pumpUntil(
  WidgetTester tester,
  Finder finder, {
  int attempts = 100,
}) async {
  for (var attempt = 0; attempt < attempts; attempt++) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty) return;
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
  }
  expect(finder, findsWidgets);
}

Future<void> _openTimeline(
  WidgetTester tester, {
  required ValidatedContentPack pack,
  PanoramaTransitionLoader? loader,
  TextDirection direction = TextDirection.ltr,
  double textScale = 1,
  Size size = const Size(430, 932),
}) async {
  await tester.binding.setSurfaceSize(size);
  addTearDown(() => tester.binding.setSurfaceSize(null));
  final destination = LocalDestinationRepository.instance.destinations.first;
  final effectiveLoader = loader ?? _TestLoader();
  if (effectiveLoader is _TestLoader) {
    await effectiveLoader.prepare(tester);
  }
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    if (effectiveLoader is _TestLoader) effectiveLoader.disposeUnused();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
  });
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => Directionality(
        textDirection: direction,
        child: MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
      ),
      home: TakeMeBackScreen(
        destination: destination,
        panoramaLoader: effectiveLoader,
        validatedPack: pack,
      ),
    ),
  );
  await _pumpUntil(tester, find.byKey(const Key('panorama-viewer')));
}

Future<void> _showPeriodSelector(WidgetTester tester) async {
  await tester.scrollUntilVisible(
    find.byKey(const Key('timeline-selector')),
    250,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ValidatedContentPack pack;

  setUpAll(() async {
    pack = await const BundledContentPackRepository().loadAndValidate();
  });

  testWidgets('timeline renders BCE and uncertain BCE/CE periods', (
    tester,
  ) async {
    await _openTimeline(tester, pack: pack);
    await _showPeriodSelector(tester);

    expect(find.textContaining('120 BCE'), findsWidgets);
    expect(find.textContaining('Circa 40 BCE–20 CE'), findsWidgets);
    expect(find.text('Select a fictional period'), findsOneWidget);
    expect(find.textContaining('not archaeological dates'), findsOneWidget);
  });

  testWidgets('period switch changes panorama and preserves camera', (
    tester,
  ) async {
    await _openTimeline(tester, pack: pack);
    final viewport = find.byKey(const Key('interactive-panorama'));
    final gesture = await tester.startGesture(tester.getCenter(viewport));
    await gesture.moveBy(const Offset(120, 32));
    await gesture.up();
    await tester.pump();
    final before = tester
        .widget<PanoramaViewer>(find.byType(PanoramaViewer))
        .orientation;

    await _showPeriodSelector(tester);
    await tester.tap(
      find.byKey(const Key('timeline-period-fictional-dusk-grid')),
    );
    await _pumpUntil(
      tester,
      find.textContaining('AI-generated abstract engineering fixture'),
    );
    final after = tester
        .widget<PanoramaViewer>(find.byType(PanoramaViewer))
        .orientation;

    expect(after.yawDegrees, closeTo(before.yawDegrees, 0.001));
    expect(after.pitchDegrees, closeTo(before.pitchDegrees, 0.001));
    expect(after.fieldOfViewDegrees, closeTo(before.fieldOfViewDegrees, 0.001));
    expect(find.byKey(const Key('narration-unavailable')), findsOneWidget);
  });

  testWidgets('rapid switch keeps the latest selected period', (tester) async {
    final loader = _TestLoader(
      delays: {
        'panorama-period-b': const Duration(milliseconds: 300),
        'panorama-4k': const Duration(milliseconds: 20),
      },
    );
    await _openTimeline(tester, pack: pack, loader: loader);
    await _showPeriodSelector(tester);

    await tester.tap(
      find.byKey(const Key('timeline-period-fictional-dusk-grid')),
    );
    await tester.pump();
    expect(find.byKey(const Key('timeline-loading')), findsOneWidget);
    await tester.tap(
      find.byKey(const Key('timeline-period-fictional-early-grid')),
    );
    await tester.pump(const Duration(milliseconds: 450));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();

    final earlyChip = tester.widget<ChoiceChip>(
      find.byKey(const Key('timeline-period-fictional-early-grid')),
    );
    expect(earlyChip.selected, isTrue);
    expect(find.byKey(const Key('timeline-loading')), findsNothing);
  });

  testWidgets('failed next period retains panorama and offers fallback', (
    tester,
  ) async {
    final loader = _TestLoader(failAssetId: 'panorama-period-b');
    await _openTimeline(tester, pack: pack, loader: loader);
    final originalImage = tester
        .widget<PanoramaViewer>(find.byType(PanoramaViewer))
        .image;
    await _showPeriodSelector(tester);
    await tester.tap(
      find.byKey(const Key('timeline-period-fictional-dusk-grid')),
    );
    await _pumpUntil(tester, find.textContaining('Previous panorama retained'));

    expect(
      tester.widget<PanoramaViewer>(find.byType(PanoramaViewer)).image,
      same(originalImage),
    );
    expect(find.byKey(const Key('panorama-fallback-toggle')), findsOneWidget);
    expect(
      tester
          .widget<ChoiceChip>(
            find.byKey(const Key('timeline-period-fictional-early-grid')),
          )
          .selected,
      isTrue,
    );
  });

  testWidgets('timeline semantics expose selected state and period label', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await _openTimeline(tester, pack: pack);
    await _showPeriodSelector(tester);

    expect(
      find.bySemanticsLabel(
        'Fictional Early Grid, 120 BCE, Synthetic blue-grid state',
      ),
      findsOneWidget,
    );
    semantics.dispose();
  });

  testWidgets('timeline wraps under large text and RTL without overflow', (
    tester,
  ) async {
    await _openTimeline(
      tester,
      pack: pack,
      direction: TextDirection.rtl,
      textScale: 2,
    );
    await _showPeriodSelector(tester);

    expect(find.byKey(const Key('timeline-selector')), findsOneWidget);
    expect(find.byType(ChoiceChip), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });

  for (final size in const [Size(360, 780), Size(393, 852), Size(430, 932)]) {
    for (final (direction, scale) in const [
      (TextDirection.ltr, 1.0),
      (TextDirection.rtl, 1.5),
      (TextDirection.ltr, 2.0),
    ]) {
      testWidgets(
        'experience screen (timeline, 360 viewer, narration, Ask PastVoy) '
        'fits ${size.width.toInt()} px, ${direction.name}, text ${scale}x',
        (tester) async {
          await _openTimeline(
            tester,
            pack: pack,
            direction: direction,
            textScale: scale,
            size: size,
          );
          expect(tester.takeException(), isNull);
          final scrollable = find.byType(Scrollable).first;
          for (var i = 0; i < 16; i++) {
            await tester.drag(scrollable, const Offset(0, -400));
            await tester.pump(const Duration(milliseconds: 50));
            final error = tester.takeException();
            if (error != null) {
              fail(error is FlutterError ? error.toStringDeep() : '$error');
            }
          }
          final ask = find.byKey(const Key('ask-tourguy-entry'));
          if (ask.evaluate().isNotEmpty) {
            await tester.ensureVisible(ask);
            await tester.pump(const Duration(milliseconds: 300));
            await tester.tap(ask);
            await tester.pump();
            expect(tester.takeException(), isNull);
            expect(find.byKey(const Key('ask-tourguy-input')), findsOneWidget);
          }
        },
      );
    }
  }
}
