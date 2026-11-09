import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/app/tourguy_app.dart';

void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  Future<void> setPhoneSurface(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(430, 932));
    addTearDown(() => tester.binding.setSurfaceSize(null));
  }

  Future<void> openDiscover(WidgetTester tester) async {
    await tester.pumpWidget(const TourGuyApp());
    await tester.tap(find.text('Where do you want to explore?'));
    await tester.pumpAndSettle();
  }

  Future<void> openCaesareaDetails(WidgetTester tester) async {
    await tester.pumpWidget(const TourGuyApp());
    await tester.scrollUntilVisible(
      find.text('Caesarea'),
      260,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Caesarea'));
    await tester.pumpAndSettle();
  }

  Future<void> openM3Experience(WidgetTester tester) async {
    await openCaesareaDetails(tester);
    final cta = find.byKey(const Key('take-me-back-cta'));
    await tester.ensureVisible(cta);
    await tester.pumpAndSettle();
    await tester.tap(cta);
    await tester.pump();
    for (var attempt = 0; attempt < 20; attempt++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump();
      if (find
          .byKey(const Key('synthetic-fixture-label'))
          .evaluate()
          .isNotEmpty) {
        break;
      }
    }
    expect(find.byKey(const Key('synthetic-fixture-label')), findsOneWidget);
    for (var attempt = 0; attempt < 30; attempt++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump();
      if (find.byKey(const Key('panorama-viewer')).evaluate().isNotEmpty) {
        break;
      }
    }
  }

  testWidgets('home screen renders the M2 landing experience', (tester) async {
    await setPhoneSurface(tester);
    await tester.pumpWidget(const TourGuyApp());

    expect(find.text('TourGuy'), findsOneWidget);
    expect(find.text('History is closer than you think.'), findsOneWidget);
    expect(find.text('Featured destinations'), findsOneWidget);
    expect(find.text('Where do you want to explore?'), findsOneWidget);
    expect(find.text('Caesarea'), findsOneWidget);
  });

  testWidgets('home search entry opens Discover', (tester) async {
    await setPhoneSurface(tester);
    await openDiscover(tester);

    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('Find your next story'), findsOneWidget);
    expect(find.byKey(const Key('destination-search')), findsOneWidget);
    expect(find.text('4 destinations'), findsOneWidget);
  });

  testWidgets('destination search filters local results', (tester) async {
    await setPhoneSurface(tester);
    await openDiscover(tester);

    await tester.enterText(
      find.byKey(const Key('destination-search')),
      'Petra',
    );
    await tester.pump();

    expect(find.text('1 destination'), findsOneWidget);
    expect(find.text('Petra'), findsWidgets);
    expect(find.text('Colosseum'), findsNothing);
  });

  testWidgets('empty destination search offers recovery', (tester) async {
    await setPhoneSurface(tester);
    await openDiscover(tester);

    await tester.enterText(
      find.byKey(const Key('destination-search')),
      'Atlantis',
    );
    await tester.pump();

    expect(find.text('0 destinations'), findsOneWidget);
    expect(find.text('No destinations found'), findsOneWidget);
    expect(find.text('Reset filters'), findsOneWidget);
  });

  testWidgets('destination card opens correct site details', (tester) async {
    await setPhoneSurface(tester);
    await openCaesareaDetails(tester);

    expect(find.text('Caesarea'), findsWidgets);
    expect(find.text('About this profile'), findsOneWidget);
    expect(find.text('Roman and Byzantine periods'), findsOneWidget);
    expect(find.text('Available experiences'), findsOneWidget);
    expect(find.byKey(const Key('take-me-back-cta')), findsOneWidget);
  });

  testWidgets('Take Me Back opens the verified synthetic M3 experience', (
    tester,
  ) async {
    await setPhoneSurface(tester);
    await openM3Experience(tester);

    expect(find.text('Take Me Back'), findsWidgets);
    expect(find.text('SYNTHETIC FIXTURE · INTERACTIVE 360°'), findsOneWidget);
    expect(find.byKey(const Key('panorama-viewer')), findsOneWidget);
    expect(find.text('Validated provenance'), findsOneWidget);
    expect(find.textContaining('Available offline:'), findsOneWidget);

    final fallback = find.byKey(const Key('panorama-fallback-toggle'));
    await tester.ensureVisible(fallback);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(fallback);
    await tester.pump();

    expect(find.textContaining('Static fallback is active'), findsOneWidget);

    final transcript = find.byKey(const Key('transcript-toggle'));
    await tester.ensureVisible(transcript);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(transcript);
    await tester.pump();

    expect(find.text('Full transcript'), findsWidgets);
    expect(
      find.textContaining('This is a synthetic engineering demonstration.'),
      findsWidgets,
    );
  });
}
