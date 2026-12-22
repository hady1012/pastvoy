import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';
import 'package:flutter_mobile/features/discover/domain/destination.dart';
import 'package:flutter_mobile/features/discover/presentation/destination_details_screen.dart';
import 'package:flutter_mobile/features/time_travel/data/time_travel_repository.dart';
import 'package:flutter_mobile/features/time_travel/presentation/time_travel_screen.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';

Destination _byId(String id) => LocalDestinationRepository.instance.destinations
    .firstWhere((destination) => destination.id == id);

Future<void> _pump(WidgetTester tester, Widget home, {Locale? locale}) async {
  await tester.binding.setSurfaceSize(const Size(430, 932));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(
    MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    ),
  );
}

/// Asset files load with real I/O, so give them real time, then a frame.
Future<void> _waitForContent(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
    if (find.byType(CircularProgressIndicator).evaluate().isEmpty) return;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('content covers the four places with three periods each', () async {
    final places = await TimeTravelRepository().loadAll();
    expect(
      places.map((place) => place.destinationId).toSet(),
      TimeTravelRepository.supportedDestinations,
    );
    final destinationIds = LocalDestinationRepository.instance.destinations
        .map((destination) => destination.id)
        .toSet();
    for (final place in places) {
      expect(destinationIds, contains(place.destinationId));
      expect(place.periods, hasLength(3), reason: place.destinationId);
      expect(place.periods.last.id, 'today');
      for (final period in place.periods) {
        final english = period.lines('en');
        final hebrew = period.lines('he');
        expect(english, isNotEmpty, reason: period.id);
        expect(hebrew, hasLength(english.length), reason: period.id);
        expect(period.label('he'), isNot(period.label('en')));
        // Arabic and French fall back to the English narration.
        expect(period.lines('ar'), english);
      }
    }
  });

  testWidgets('details offer the time-travel film for Petra', (tester) async {
    await _pump(
      tester,
      DestinationDetailsScreen(destination: _byId('petra-demo')),
    );
    await tester.pumpAndSettle();
    final play = find.byKey(const Key('play-time-travel'));
    await tester.scrollUntilVisible(play, 200);
    expect(play, findsOneWidget);
    expect(find.byKey(const Key('watch-360-video')), findsNothing);

    // The main Take Me Back button opens the film too.
    final cta = find.byKey(const Key('take-me-back-cta'));
    await tester.ensureVisible(cta);
    await tester.pumpAndSettle();
    await tester.tap(cta);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(TimeTravelScreen), findsOneWidget);
    await tester.tap(find.byKey(const Key('time-travel-close')));
    await tester.pumpAndSettle();
  });

  testWidgets('film narrates each period, then opens the period switcher', (
    tester,
  ) async {
    final spoken = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      NarrationVoice.channel,
      (call) async {
        if (call.method == 'speak') {
          spoken.add((call.arguments as Map)['text'] as String);
          return false;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        NarrationVoice.channel,
        null,
      ),
    );

    await _pump(tester, TimeTravelScreen(destination: _byId('colosseum-demo')));
    await _waitForContent(tester);
    final place = await tester.runAsync(
      () => TimeTravelRepository().forDestination('colosseum-demo'),
    );
    final firstLine = place!.periods.first.lines('en').first;
    expect(find.text(firstLine), findsOneWidget);
    expect(find.text(place.periods.first.label('en')), findsOneWidget);

    // Let the whole film play (each sentence is shown 3–10 s).
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(seconds: 10));
    }
    await tester.pump(const Duration(seconds: 1));
    expect(spoken, hasLength(6));
    expect(spoken.first, firstLine);

    for (final period in place.periods) {
      expect(
        find.byKey(Key('time-travel-period-${period.id}')),
        findsOneWidget,
      );
    }
    await tester.tap(
      find.byKey(Key('time-travel-period-${place.periods.first.id}')),
    );
    await tester.pump();
    expect(find.text(place.periods.first.label('en')), findsWidgets);
    expect(find.byKey(const Key('time-travel-replay')), findsOneWidget);
    // The chosen period's story is shown under the 360° view.
    expect(
      find.text(place.periods.first.lines('en').join(' ')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('skip jumps straight to the 360° view, in Hebrew too', (
    tester,
  ) async {
    await _pump(
      tester,
      TimeTravelScreen(destination: _byId('giza-pyramids')),
      locale: const Locale('he'),
    );
    await _waitForContent(tester);
    await tester.tap(find.byKey(const Key('time-travel-skip')));
    await tester.pump();
    expect(find.byKey(const Key('time-travel-period-today')), findsOneWidget);
    expect(find.byKey(const Key('time-travel-replay')), findsOneWidget);
    await tester.tap(find.byKey(const Key('time-travel-close')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  test('narration voice reports false when no voice is available', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          NarrationVoice.channel,
          (call) async => throw PlatformException(code: 'none'),
        );
    expect(await const NarrationVoice().speak('hello', 'en'), isFalse);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(NarrationVoice.channel, null);
  });
}
