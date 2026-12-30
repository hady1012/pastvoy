// Drives the real app, with real storage and network, through every feature.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:flutter_mobile/core/media/network_media.dart';
import 'package:flutter_mobile/features/discover/presentation/destination_details_screen.dart';
import 'package:flutter_mobile/features/discover/presentation/widgets/destination_card.dart';
import 'package:flutter_mobile/features/home/presentation/home_screen.dart';
import 'package:flutter_mobile/features/quiz/data/local_quiz_repository.dart';
import 'package:flutter_mobile/features/quiz/presentation/quiz_screen.dart';
import 'package:flutter_mobile/features/time_travel/data/time_travel_repository.dart';
import 'package:flutter_mobile/main.dart' as app;

final _results = <String, String>{};
late WidgetTester t;

Finder k(String key) => find.byKey(Key(key));

Future<void> settle([int ms = 900]) async {
  for (var i = 0; i < ms; i += 100) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

Future<void> waitFor(Finder finder, {int seconds = 15}) async {
  for (var i = 0; i < seconds * 5; i++) {
    if (finder.evaluate().isNotEmpty) return;
    await t.pump(const Duration(milliseconds: 200));
  }
  fail('Not found in $seconds s: $finder');
}

Future<void> show(Finder finder) async {
  if (finder.evaluate().isEmpty) {
    for (final delta in [260.0, -260.0]) {
      try {
        await t.scrollUntilVisible(
          finder,
          delta,
          scrollable: find.byType(Scrollable).first,
          maxScrolls: 60,
        );
        break;
      } on StateError {
        continue;
      }
    }
  }
  await waitFor(finder, seconds: 3);
  await t.ensureVisible(finder.first);
  await settle(500);
}

Future<void> tap(Finder finder) async {
  await show(finder);
  await t.tap(finder.first);
  await settle();
}

Future<void> tapKey(String key) => tap(k(key));

Future<void> type(String key, String text) async {
  await show(k(key));
  await t.enterText(k(key), text);
  await settle(600);
}

Future<void> home() async {
  FocusManager.instance.primaryFocus?.unfocus();
  t
      .state<NavigatorState>(find.byType(Navigator).first)
      .popUntil((route) => route.isFirst);
  await settle();
  await waitFor(find.byType(HomeScreen));
}

Future<void> openCaesarea() async {
  await tap(
    find.byWidgetPredicate(
      (w) => w is DestinationCard && w.destination.id == 'caesarea-demo',
    ),
  );
  await waitFor(find.byType(DestinationDetailsScreen));
}

Future<void> openTool(String id) async {
  await tapKey('open-toolbox');
  await tapKey('tool-$id');
}

Future<void> check(String name, Future<void> Function() body) async {
  try {
    await body();
    final error = t.takeException();
    if (error != null) throw StateError('$error');
    _results[name] = 'PASS';
  } catch (error) {
    t.takeException();
    _results[name] = 'FAIL ${'$error'.split('\n').take(4).join(' / ')}';
  }
  debugPrint('DEVICE_CHECK $name: ${_results[name]}');
  try {
    if (find.byType(HomeScreen, skipOffstage: false).evaluate().isNotEmpty) {
      await home();
    }
  } catch (error) {
    debugPrint('DEVICE_CHECK could not return home after $name: $error');
  }
}

Future<void> start() async {
  runApp(const SizedBox());
  await settle(300);
  await app.main();
  await settle(1500);
}

Future<void> signIn() async {
  await waitFor(k('login-username'));
  await type('login-username', 'Hady');
  await type('login-password', '1234');
  await tapKey('login-submit');
  await settle(1500);
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('all 35 features', (tester) async {
    t = tester;
    final links = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      ExternalLinkLauncher.channel,
      (call) async {
        links.add(call);
        return true;
      },
    );
    await start();

    await check('01 login', () async {
      await signIn();
      expect(k('login-card'), findsNothing);
    });
    await check('02 onboarding', () async {
      for (var i = 0; i < 3; i++) {
        await tapKey('onboarding-next');
      }
      await waitFor(find.byType(HomeScreen));
    });
    await check('03 settings: text size', () async {
      await tapKey('open-settings');
      await tapKey('text-size-large');
      await tapKey('text-size-standard');
    });
    await check('04 light and dark theme', () async {
      await tapKey('open-settings');
      await tapKey('appearance-dark');
      await settle();
      expect(
        Theme.of(t.element(k('settings-screen'))).brightness,
        Brightness.dark,
      );
      await tapKey('appearance-light');
    });
    await check('05 languages', () async {
      for (final (code, text) in [
        ('he', 'כלי טיול'),
        ('ar', 'أدوات السفر'),
        ('fr', 'Outils de voyage'),
        ('es', 'Herramientas de viaje'),
        ('de', 'Reisewerkzeuge'),
        ('it', 'Strumenti di viaggio'),
        ('pt', 'Ferramentas de viagem'),
        ('en', 'Travel tools'),
      ]) {
        await tapKey('language-selector');
        await tap(k('language-$code'));
        await waitFor(find.text(text), seconds: 5);
      }
    });
    await check('06 search and filter', () async {
      await tap(find.text('View all'));
      await type('destination-search', 'petra');
      expect(find.text('1 destination'), findsOneWidget);
    });
    await check('07 sort places', () async {
      await tap(find.text('View all'));
      await tapKey('sort-places');
      await t.tap(find.text('Oldest first').last);
      await settle();
      await show(find.byType(DestinationCard));
      expect(
        t.widget<DestinationCard>(find.byType(DestinationCard).first)
            .destination
            .id,
        'giza-pyramids',
      );
    });
    await check('08 map of all places', () async {
      await tap(find.text('View all'));
      await tapKey('open-sites-map');
      await settle(1500);
      final name = k('map-name-stonehenge');
      await t.scrollUntilVisible(
        name,
        150,
        scrollable: find.descendant(
          of: k('sites-map-names'),
          matching: find.byType(Scrollable),
        ),
      );
      await settle(400);
      await t.tap(name);
      await settle();
      expect(k('sites-map-selected'), findsOneWidget);
      await t.tap(k('marker-stonehenge'));
      await settle();
      await tapKey('sites-map-open');
      await waitFor(find.byType(DestinationDetailsScreen));
    });
    await check('09 saved places', () async {
      await openCaesarea();
      await tapKey('toggle-saved-destination');
      await home();
      await tapKey('open-saved-destinations');
      await waitFor(k('saved-caesarea-demo'));
    });
    await check('10 directions and share', () async {
      await openCaesarea();
      await tapKey('open-directions');
      await tapKey('share-destination');
      expect(links.map((c) => c.method), containsAll(['openUrl', 'share']));
    });
    await check('11 time-travel film', () async {
      await openCaesarea();
      await tapKey('take-me-back-cta');
      await waitFor(k('time-travel-skip'));
      await settle(6000);
      debugPrint(
        'DEVICE_CHECK info: voice missing bar shown: '
        '${k('time-travel-install-voice').evaluate().isNotEmpty}',
      );
      await t.tap(k('time-travel-skip'));
      await settle(2500);
      for (final id in ['herodian', 'crusader']) {
        await t.tap(k('time-travel-period-$id'));
        await settle(4000);
        await waitFor(k('photo-$id'));
      }
      await t.tap(k('time-travel-period-today'));
      await waitFor(k('panorama-wide'), seconds: 60);
      await settle(2000);
    });
    await check('12 ask PastVoy', () async {
      await openCaesarea();
      await tapKey('open-place-guide');
      await waitFor(k('place-guide-input'));
      await type('place-guide-input', 'Who conquered the city in 1265?');
      await tapKey('place-guide-ask');
      expect(find.textContaining('1265'), findsWidgets);
      expect(k('place-guide-answer'), findsOneWidget);
    });
    await check('13 quiz', () async {
      await openCaesarea();
      await tapKey('open-quiz');
      final questions = LocalQuizRepository.instance.questionsFor(
        'caesarea-demo',
      );
      for (final (i, q) in questions.indexed) {
        final option = i == 0
            ? (q.correctIndex + 1) % q.options.length
            : q.correctIndex;
        await tapKey('quiz-option-$option');
        await tapKey('quiz-next');
      }
      expect(find.text('You scored 2 out of 3'), findsOneWidget);
      await check14(questions);
    });
    await check('16 quiz history', () async {
      await openTool('quiz-history');
      expect(find.text('2 / 3'), findsOneWidget);
    });
    await check('17 visited places', () async {
      await openCaesarea();
      await tapKey('toggle-visited');
      expect(find.text('Visited'), findsOneWidget);
      await home();
      await show(k('visited-progress'));
      expect(find.text('Visited 1 of 12 places'), findsOneWidget);
    });
    await check('18 visit date', () async {
      await openCaesarea();
      await tapKey('visit-date');
      await t.tap(find.text('OK'));
      await settle();
      expect(find.textContaining('Visited on'), findsOneWidget);
    });
    await check('19 star rating', () async {
      await openCaesarea();
      await tapKey('rate-4');
      expect(t.widget<IconButton>(k('rate-4')).isSelected, isTrue);
      expect(t.widget<IconButton>(k('rate-5')).isSelected, isFalse);
    });
    await check('20 nearest places', () async {
      await openCaesarea();
      await tapKey('nearby-jerusalem-demo');
      expect(
        t
            .widget<DestinationDetailsScreen>(
              find.byType(DestinationDetailsScreen),
            )
            .destination
            .id,
        'jerusalem-demo',
      );
    });
    await check('21 visit notes', () async {
      await openCaesarea();
      await tapKey('visit-note-edit');
      await t.enterText(k('visit-note-field'), 'Sunset at the aqueduct');
      await settle();
      await t.tap(k('visit-note-save'));
      await settle(1500);
      await show(k('visit-note-text'));
      expect(find.text('Sunset at the aqueduct'), findsWidgets);
    });
    await check('22 notes search', () async {
      await tapKey('open-visit-notes');
      await type('visit-notes-search', 'sunset');
      expect(find.byKey(const ValueKey('note-caesarea-demo')), findsOneWidget);
      await type('visit-notes-search', 'zzz');
      expect(k('visit-notes-no-matches'), findsOneWidget);
    });
    await check('23 share notes', () async {
      links.clear();
      await tapKey('open-visit-notes');
      await tapKey('export-visit-notes');
      expect('${links.single.arguments}', contains('Sunset'));
    });
    await check('24 recently viewed', () async {
      await show(find.byKey(const ValueKey('recent-caesarea-demo')));
    });
    await check('25 daily history fact', () async {
      await tapKey('daily-fact');
      await waitFor(find.byType(DestinationDetailsScreen));
    });
    await check('26 search all history', () async {
      await openTool('search');
      await type('history-search', 'vesuvius');
      await waitFor(find.textContaining('Pompeii ·'));
    });
    await check('27 timeline', () async {
      await openTool('timeline');
      await waitFor(k('timeline-giza-pyramids-old-kingdom'));
      await show(k('timeline-pompeii-ruins-rediscovery'));
    });
    await check('28 compare', () async {
      await openTool('compare');
      await show(k('compare-distance'));
      expect(find.text('247 km'), findsOneWidget);
    });
    await check('29 flashcards', () async {
      await openTool('flashcards');
      await tapKey('flashcard-show');
      await tapKey('flashcard-know');
      expect(find.text('35 cards left'), findsOneWidget);
    });
    await check('30 mixed quiz', () async {
      await openTool('mixed-quiz');
      final quiz = t.widget<QuizScreen>(find.byType(QuizScreen));
      for (final q in quiz.questions) {
        await tapKey('quiz-option-${q.correctIndex}');
        await tapKey('quiz-next');
      }
      expect(find.text('You scored 10 out of 10'), findsOneWidget);
    });
    await check('31 trip planner', () async {
      await openTool('trip');
      for (final id in ['stonehenge', 'caesarea-demo', 'colosseum-demo']) {
        await tapKey('trip-add');
        final choice = k('trip-choose-$id');
        await t.scrollUntilVisible(
          choice,
          120,
          scrollable: find.byType(Scrollable).last,
        );
        await settle(400);
        await t.tap(choice);
        await settle(1200);
      }
      await show(k('trip-stop-2-colosseum-demo'));
      links.clear();
      await tapKey('trip-open-map');
      expect('${links.single.arguments}', contains('google.com'));
    });
    await check('32 packing list', () async {
      await openTool('packing');
      await tapKey('pack-water');
      await type('packing-new', 'Camera');
      await tapKey('packing-add');
      await show(k('packing-progress'));
      expect(find.text('1 of 9 packed'), findsOneWidget);
    });
    await check('33 badges', () async {
      await openTool('badges');
      expect(find.text('3 of 8 earned'), findsOneWidget);
    });
    await check('34 backup and restore', () async {
      await openTool('backup');
      await tapKey('backup-copy');
      await waitFor(find.textContaining('Backup copied'));
      final text = (await Clipboard.getData('text/plain'))?.text ?? '';
      debugPrint('DEVICE_CHECK info: after copy ${text.length} characters');
      await Clipboard.setData(const ClipboardData(text: 'probe'));
      final probe = await Clipboard.getData('text/plain');
      debugPrint('DEVICE_CHECK info: plain clipboard probe: ${probe?.text}');
      expect(text, contains('Sunset'));
      await home();
      await openTool('packing');
      await tapKey('packing-reset');
      await home();
      await openTool('backup');
      await type('backup-input', text);
      await tapKey('backup-restore');
      await t.tap(k('backup-confirm'));
      await settle(2000);
      expect(find.text('Your data was restored.'), findsOneWidget);
      await home();
      await openTool('packing');
      expect(find.text('1 of 9 packed'), findsOneWidget);
    });
    await check('35 auto-lock', () async {
      await tapKey('open-settings');
      await tapKey('settings-auto-lock-menu');
      await t.tap(k('auto-lock-10').last);
      await settle();
      await waitFor(k('lock-screen'), seconds: 25);
      await t.tap(k('lock-unlock'));
      await settle();
      await t.enterText(k('lock-password'), '1234');
      await settle();
      await t.tap(k('lock-confirm'));
      await settle(2000);
      expect(k('lock-screen'), findsNothing);
      await tapKey('settings-auto-lock-menu');
      await t.tap(k('auto-lock-0').last);
      await settle();
    });

    await check('restart keeps saved data', () async {
      await start();
      await signIn();
      await waitFor(find.byType(HomeScreen));
      await show(k('visited-progress'));
      expect(find.text('Visited 1 of 12 places'), findsOneWidget);
      await home();
      await openTool('trip');
      await show(k('trip-stop-0-stonehenge'));
      await home();
      await openCaesarea();
      await show(k('rate-4'));
      expect(t.widget<IconButton>(k('rate-4')).isSelected, isTrue);
      await show(k('visit-note-text'));
    });

    for (final language in TimeTravelPeriod.narrationLanguages) {
      final outcome = await const NarrationVoice()
          .speak('1', language)
          .timeout(
            const Duration(seconds: 20),
            onTimeout: () => NarrationOutcome.unavailable,
          );
      debugPrint('DEVICE_CHECK info: phone voice $language: ${outcome.name}');
    }

    // Last, because they leave the app: the real share sheet and browser.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      ExternalLinkLauncher.channel,
      null,
    );
    debugPrint(
      'DEVICE_CHECK info: real share sheet opened: '
      '${await ExternalLinkLauncher.share('PastVoy test')}',
    );
    debugPrint(
      'DEVICE_CHECK info: real map link opened: '
      '${await ExternalLinkLauncher.open(Uri.parse('https://www.google.com/maps/dir/?api=1&destination=32.4996,34.8917'))}',
    );
    final failed = _results.entries.where((e) => e.value != 'PASS');
    debugPrint(
      'DEVICE_CHECK DONE ${_results.length - failed.length} of '
      '${_results.length} passed',
    );
    expect(failed, isEmpty);
  }, timeout: const Timeout(Duration(minutes: 28)));
}

/// Runs on the quiz result page: the review and the practice round.
Future<void> check14(List<dynamic> questions) async {
  Future<void> part(String name, Future<void> Function() body) async {
    try {
      await body();
      _results[name] = 'PASS';
    } catch (error) {
      _results[name] = 'FAIL ${'$error'.split('\n').take(3).join(' / ')}';
    }
    debugPrint('DEVICE_CHECK $name: ${_results[name]}');
  }

  await part('14 quiz answer review', () async {
    await show(k('quiz-review-0'));
    expect(find.textContaining('Correct answer:'), findsWidgets);
  });
  await part('15 practise mistakes', () async {
    await tapKey('quiz-practise-mistakes');
    expect(find.text('Question 1 of 1'), findsOneWidget);
  });
}
