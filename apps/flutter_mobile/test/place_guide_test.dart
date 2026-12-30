import 'package:flutter/material.dart';
import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';
import 'package:flutter_mobile/features/discover/presentation/destination_details_screen.dart';
import 'package:flutter_mobile/features/place_guide/domain/place_guide.dart';
import 'package:flutter_mobile/features/place_guide/presentation/place_guide_screen.dart';
import 'package:flutter_mobile/features/time_travel/data/time_travel_repository.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<PlaceGuide> guideFor(String id, String language) async {
    final place = await TimeTravelRepository().forDestination(id);
    return PlaceGuide(place!, language);
  }

  test('finds the fact a question is about', () async {
    final petra = await guideFor('petra-demo', 'en');
    expect(
      petra.ask('Was there an earthquake?').first.text,
      contains('earthquake'),
    );
    expect(petra.ask('Who was Burckhardt?').first.text, contains('Burckhardt'));
    expect(petra.ask('earthquake').length, lessThanOrEqualTo(2));
  });

  test('answers in Hebrew, including attached prefixes', () async {
    final caesarea = await guideFor('caesarea-demo', 'he');
    final answer = caesarea.ask('מה עשה הורדוס?');
    expect(answer, isNotEmpty);
    expect(answer.first.text, contains('הורדוס'));
  });

  test('does not guess when nothing matches', () async {
    final petra = await guideFor('petra-demo', 'en');
    expect(petra.ask('What is the best pizza?'), isEmpty);
    expect(petra.ask('???'), isEmpty);
  });

  test('every place offers its periods in every narration language', () async {
    for (final place in await TimeTravelRepository().loadAll()) {
      for (final language in TimeTravelPeriod.narrationLanguages) {
        final guide = PlaceGuide(place, language);
        expect(guide.periods, hasLength(3), reason: place.destinationId);
        for (final period in guide.periods) {
          expect(guide.about(period), isNotEmpty);
        }
      }
    }
  });

  testWidgets('asking, choosing a period and an unknown question', (
    tester,
  ) async {
    final petra = LocalDestinationRepository.instance.destinations.firstWhere(
      (destination) => destination.id == 'petra-demo',
    );
    const place = TimeTravelPlace(
      destinationId: 'petra-demo',
      periods: [
        TimeTravelPeriod(
          id: 'old',
          labels: {'en': 'Capital'},
          narration: {
            'en': ['Traders carved the Treasury.', 'Caravans brought incense.'],
          },
        ),
        TimeTravelPeriod(
          id: 'today',
          labels: {'en': 'Today'},
          narration: {
            'en': ['Visitors walk through the Siq.'],
          },
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: PlaceGuideScreen(
          destination: petra,
          loadPlace: (_) async => place,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final ask = find.byKey(const Key('place-guide-ask'));
    await tester.tap(ask);
    await tester.pumpAndSettle();
    expect(find.text('Enter a question first.'), findsOneWidget);

    final input = find.byKey(const Key('place-guide-input'));
    await tester.enterText(input, 'Who carved the treasury?');
    await tester.tap(ask);
    await tester.pumpAndSettle();
    expect(find.text('Traders carved the Treasury.'), findsOneWidget);

    await tester.tap(find.widgetWithText(ActionChip, 'Today'));
    await tester.pumpAndSettle();
    expect(find.text('Visitors walk through the Siq.'), findsOneWidget);
    expect(find.text('Traders carved the Treasury.'), findsNothing);

    await tester.enterText(input, 'Best pizza?');
    await tester.tap(ask);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('place-guide-no-match')), findsOneWidget);
  });

  testWidgets('the place page opens Ask PastVoy', (tester) async {
    final petra = LocalDestinationRepository.instance.destinations.firstWhere(
      (destination) => destination.id == 'petra-demo',
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: DestinationDetailsScreen(destination: petra),
      ),
    );
    await tester.pumpAndSettle();
    final button = find.byKey(const Key('open-place-guide'));
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(PlaceGuideScreen), findsOneWidget);
  });
}
