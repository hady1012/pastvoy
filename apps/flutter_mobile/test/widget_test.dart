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

  testWidgets('Take Me Back opens an honest offline preview', (tester) async {
    await setPhoneSurface(tester);
    await openCaesareaDetails(tester);

    final cta = find.byKey(const Key('take-me-back-cta'));
    await tester.ensureVisible(cta);
    await tester.pumpAndSettle();
    await tester.tap(cta);
    await tester.pumpAndSettle();

    expect(find.text('Take Me Back'), findsOneWidget);
    expect(find.text('A glimpse of the journey'), findsOneWidget);
    expect(find.text('PREVIEW ONLY · NOT A 360° EXPERIENCE'), findsOneWidget);
    expect(find.textContaining('Available offline:'), findsOneWidget);
  });
}
