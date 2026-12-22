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

  test('every place has a film with three narrated periods', () async {
    final places = await TimeTravelRepository().loadAll();
    final destinationIds = LocalDestinationRepository.instance.destinations
        .map((destination) => destination.id)
        .toSet();
    // Every place in the app has a film.
    expect(places.map((place) => place.destinationId).toSet(), destinationIds);
    expect(TimeTravelRepository.supportedDestinations, destinationIds);
    for (final place in places) {
      expect(destinationIds, contains(place.destinationId));
      expect(place.periods, hasLength(3), reason: place.destinationId);
      expect(place.periods.last.id, 'today');
      expect(place.panorama, isNotNull, reason: place.destinationId);
      // Past periods show something different from today's panorama.
      expect(
        place.periods.where((p) => p.historicImage != null),
        isNotEmpty,
        reason: place.destinationId,
      );
      for (final period in place.periods) {
        final english = period.lines('en');
        final hebrew = period.lines('he');
        expect(english, isNotEmpty, reason: period.id);
        expect(hebrew, hasLength(english.length), reason: period.id);
        expect(period.label('he'), isNot(period.label('en')));
        for (final language in ['ar', 'fr', 'es', 'de', 'it', 'pt']) {
          expect(period.lines(language), hasLength(english.length));
          expect(period.label(language), isNotEmpty);
        }
        if (period.id != 'today' && period.historicImage != null) {
          expect(period.historicImage!.imageUri.host, 'commons.wikimedia.org');
          expect(period.historicImage!.author, isNotEmpty);
        }
        expect(period.lines('es'), isNot(english), reason: period.id);
        // Languages without narration fall back to English.
        expect(period.lines('ja'), english);
      }
    }
  });

  testWidgets('Take Me Back plays the film for Caesarea', (tester) async {
    await _pump(
      tester,
      DestinationDetailsScreen(destination: _byId('caesarea-demo')),
    );
    await tester.pumpAndSettle();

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

  testWidgets('missing voice offers install; voice language can change', (
    tester,
  ) async {
    var installs = 0;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      NarrationVoice.channel,
      (call) async {
        if (call.method == 'speak') return 'missing_language';
        if (call.method == 'installVoice') {
          installs++;
          return true;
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
    await _pump(tester, TimeTravelScreen(destination: _byId('petra-demo')));
    await _waitForContent(tester);
    await tester.pump();
    final install = find.byKey(const Key('time-travel-install-voice'));
    expect(install, findsOneWidget);
    await tester.tap(install);
    await tester.pump();
    expect(installs, 1);

    final place = await tester.runAsync(
      () => TimeTravelRepository().forDestination('petra-demo'),
    );
    await tester.tap(find.byKey(const Key('time-travel-voice-language')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('voice-language-he')).last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text(place!.periods.first.lines('he').first), findsOneWidget);

    // Muting hides the missing-voice prompt.
    await tester.tap(find.byKey(const Key('time-travel-mute')));
    await tester.pump();
    expect(install, findsNothing);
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
    expect(
      await const NarrationVoice().speak('hello', 'en'),
      NarrationOutcome.unavailable,
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(NarrationVoice.channel, null);
  });

  test('recordings are used only when they match the current line', () {
    const period = TimeTravelPeriod(
      id: 'herodian',
      labels: {'en': 'Herod'},
      narration: {
        'en': ['First line.', 'Second line.'],
      },
      recordings: {
        'en': [
          NarrationRecording(asset: 'a/1.ogg', text: 'First line.'),
          NarrationRecording(asset: 'a/2.ogg', text: 'Old text.'),
        ],
      },
    );
    expect(period.recordingFor('en', 0), 'a/1.ogg');
    expect(period.recordingFor('en', 1), isNull);
    expect(period.recordingFor('he', 0), 'a/1.ogg');
    expect(period.recordingFor('en', 5), isNull);
  });

  test('a recording that cannot play falls back to the phone voice', () async {
    final calls = <String>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(NarrationVoice.channel, (call) async {
          calls.add(call.method);
          return 'done';
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(NarrationVoice.channel, null),
    );
    final outcome = await const NarrationVoice().speak(
      'hello',
      'en',
      recording: 'assets/time_travel/audio/missing.ogg',
    );
    expect(outcome, NarrationOutcome.spoken);
    expect(calls, ['speak']);
  });
}
