import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobile/app/tourguy_app.dart';
import 'package:flutter_mobile/core/localization/app_locale_controller.dart';
import 'package:flutter_mobile/core/media/network_media.dart';
import 'package:flutter_mobile/core/storage/key_value_store.dart';
import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';
import 'package:flutter_mobile/features/discover/domain/destination.dart';
import 'package:flutter_mobile/features/discover/presentation/destination_details_screen.dart';
import 'package:flutter_mobile/features/discover/presentation/discover_screen.dart';
import 'package:flutter_mobile/features/discover/presentation/widgets/destination_card.dart';
import 'package:flutter_mobile/features/history/presentation/daily_fact_card.dart';
import 'package:flutter_mobile/features/history/presentation/history_search_screen.dart';
import 'package:flutter_mobile/features/history/presentation/sites_timeline_screen.dart';
import 'package:flutter_mobile/features/my_data/my_data.dart';
import 'package:flutter_mobile/features/quiz/presentation/flashcards_screen.dart';
import 'package:flutter_mobile/features/quiz/presentation/quiz_history_screen.dart';
import 'package:flutter_mobile/features/quiz/presentation/quiz_screen.dart';
import 'package:flutter_mobile/features/time_travel/data/time_travel_repository.dart';
import 'package:flutter_mobile/features/toolbox/presentation/backup_screen.dart';
import 'package:flutter_mobile/features/toolbox/presentation/badges_screen.dart';
import 'package:flutter_mobile/features/toolbox/presentation/compare_screen.dart';
import 'package:flutter_mobile/features/toolbox/presentation/packing_screen.dart';
import 'package:flutter_mobile/features/toolbox/presentation/toolbox_screen.dart';
import 'package:flutter_mobile/features/toolbox/presentation/trip_screen.dart';
import 'package:flutter_mobile/features/visit_notes/presentation/visit_notes_controller.dart';
import 'package:flutter_mobile/features/visit_notes/presentation/visit_notes_widgets.dart';
import 'package:flutter_mobile/features/visited/presentation/visited_places_controller.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

late List<TimeTravelPlace> _places;

Future<List<TimeTravelPlace>> _loadPlaces() async => _places;

Future<void> _open(WidgetTester tester, Widget home, {MyData? data}) async {
  await tester.binding.setSurfaceSize(const Size(430, 1800));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  final app = MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  );
  await tester.pumpWidget(
    data == null ? app : MyDataScope(data: data, child: app),
  );
  await tester.pumpAndSettle();
}

MyData _data([MemoryKeyValueStore? store]) {
  final data = MyData(store ?? MemoryKeyValueStore());
  addTearDown(data.dispose);
  return data;
}

Future<void> _tap(WidgetTester tester, String key) async {
  final target = find.byKey(Key(key));
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
  await tester.tap(target);
  await tester.pumpAndSettle();
}

/// Records what the app sends to the phone's share sheet and browser.
List<MethodCall> _recordLinks(WidgetTester tester) {
  final calls = <MethodCall>[];
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(ExternalLinkLauncher.channel, (
    call,
  ) async {
    calls.add(call);
    return true;
  });
  addTearDown(
    () =>
        messenger.setMockMethodCallHandler(ExternalLinkLauncher.channel, null),
  );
  return calls;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async => _places = await TimeTravelRepository().loadAll());

  final petra = LocalDestinationRepository.instance.byId('petra-demo')!;

  testWidgets('the daily fact opens its place', (tester) async {
    await _open(
      tester,
      Scaffold(
        body: DailyFactCard(loadPlaces: _loadPlaces, today: DateTime(2027)),
      ),
    );
    expect(find.text('History fact of the day'), findsOneWidget);
    await _tap(tester, 'daily-fact');
    expect(find.byType(DestinationDetailsScreen), findsOneWidget);
  });

  testWidgets('history search finds facts in all places', (tester) async {
    await _open(tester, const HistorySearchScreen(loadPlaces: _loadPlaces));
    final field = find.byKey(const Key('history-search'));
    await tester.enterText(field, 'vesuvius');
    await tester.pumpAndSettle();
    expect(find.textContaining('Pompeii ·'), findsOneWidget);
    await tester.enterText(field, 'no such words');
    await tester.pumpAndSettle();
    expect(find.text('No facts match your search.'), findsOneWidget);
  });

  testWidgets('the timeline starts with the oldest period', (tester) async {
    await _open(tester, const SitesTimelineScreen(loadPlaces: _loadPlaces));
    final giza = tester.getTopLeft(
      find.byKey(const Key('timeline-giza-pyramids-old-kingdom')),
    );
    final stonehenge = tester.getTopLeft(
      find.byKey(const Key('timeline-stonehenge-neolithic')),
    );
    expect(giza.dy, lessThan(stonehenge.dy));
    expect(find.text('Today'), findsNothing);
  });

  testWidgets('places can be sorted', (tester) async {
    await _open(
      tester,
      const DiscoverScreen(repository: LocalDestinationRepository.instance),
    );
    String firstCard() => tester
        .widget<DestinationCard>(find.byType(DestinationCard).first)
        .destination
        .id;
    Future<void> sortBy(String label) async {
      await _tap(tester, 'sort-places');
      await tester.tap(find.text(label).last);
      await tester.pumpAndSettle();
    }

    await sortBy('Oldest first');
    expect(firstCard(), 'giza-pyramids');
    await sortBy('Name');
    final names = [
      for (final place in LocalDestinationRepository.instance.destinations)
        (place.name, place.id),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    expect(firstCard(), names.first.$2);
  });

  testWidgets('comparing two places shows their distance', (tester) async {
    await _open(tester, const CompareScreen());
    expect(find.byKey(const Key('compare-distance')), findsOneWidget);
    await tester.tap(find.byType(DropdownButtonFormField<Destination>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stonehenge').last);
    await tester.pumpAndSettle();
    // The chosen place is in the picker and in the table.
    expect(find.text('Stonehenge'), findsNWidgets(2));
  });

  testWidgets('the place page rates, dates and lists nearby places', (
    tester,
  ) async {
    final store = MemoryKeyValueStore();
    final data = _data(store);
    final visited = VisitedPlacesController(store);
    addTearDown(visited.dispose);
    await _open(
      tester,
      VisitedPlacesScope(
        controller: visited,
        child: MyDataScope(
          data: data,
          child: DestinationDetailsScreen(destination: petra),
        ),
      ),
    );
    await _tap(tester, 'rate-4');
    expect(data.ratings.value, {'petra-demo': 4});

    expect(find.byKey(const Key('visit-date')), findsNothing);
    await _tap(tester, 'toggle-visited');
    await _tap(tester, 'visit-date');
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(data.visitDates.value, contains('petra-demo'));
    expect(find.textContaining('Visited on'), findsOneWidget);

    await _tap(tester, 'toggle-visited');
    expect(data.visitDates.value, isEmpty);

    expect(find.byKey(const Key('nearby-jerusalem-demo')), findsOneWidget);
    await _tap(tester, 'nearby-jerusalem-demo');
    expect(find.byType(DestinationDetailsScreen), findsOneWidget);
  });

  testWidgets('flashcards show the answer and count down', (tester) async {
    await _open(tester, const FlashcardsScreen());
    expect(find.text('36 cards left'), findsOneWidget);
    expect(find.byKey(const Key('flashcard-answer')), findsNothing);
    await _tap(tester, 'flashcard-show');
    expect(find.byKey(const Key('flashcard-answer')), findsOneWidget);
    await _tap(tester, 'flashcard-again');
    expect(find.text('36 cards left'), findsOneWidget);
    await _tap(tester, 'flashcard-show');
    await _tap(tester, 'flashcard-know');
    expect(find.text('35 cards left'), findsOneWidget);
  });

  testWidgets('a mixed quiz is played from the tools and saved', (
    tester,
  ) async {
    final data = _data();
    await _open(tester, const ToolboxScreen(), data: data);
    await _tap(tester, 'tool-mixed-quiz');
    expect(find.text('Question 1 of 10'), findsOneWidget);
    final quiz = tester.widget<QuizScreen>(find.byType(QuizScreen));
    for (final question in quiz.questions) {
      await _tap(tester, 'quiz-option-${question.correctIndex}');
      await _tap(tester, 'quiz-next');
    }
    expect(find.text('You scored 10 out of 10'), findsOneWidget);
    expect(data.quizHistory.value.single.quizId, QuizAttempt.mixedQuizId);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the quiz history lists and clears quizzes', (tester) async {
    final data = _data();
    await data.addQuizAttempt(
      QuizAttempt(
        quizId: 'petra-demo',
        score: 2,
        total: 3,
        finishedAt: DateTime(2027, 1, 5),
      ),
    );
    await _open(tester, QuizHistoryScreen(data: data));
    expect(find.text('Petra'), findsOneWidget);
    expect(find.text('2 / 3'), findsOneWidget);
    await _tap(tester, 'quiz-history-clear');
    expect(find.text('Finish a quiz to see it here.'), findsOneWidget);
  });

  testWidgets('a trip is planned, reordered and opened in maps', (
    tester,
  ) async {
    final links = _recordLinks(tester);
    final data = _data();
    await _open(tester, TripScreen(data: data));
    expect(find.text('Add places to plan a trip.'), findsOneWidget);
    await _tap(tester, 'trip-add');
    await _tap(tester, 'trip-choose-petra-demo');
    expect(data.trip.value, ['petra-demo']);

    await data.trip.save(['stonehenge', 'petra-demo', 'colosseum-demo']);
    await tester.pumpAndSettle();
    await _tap(tester, 'trip-shorten');
    expect(data.trip.value, ['stonehenge', 'colosseum-demo', 'petra-demo']);

    await tester.tap(find.byTooltip('Move down').first);
    await tester.pumpAndSettle();
    expect(data.trip.value.first, 'colosseum-demo');

    await _tap(tester, 'trip-open-map');
    expect(links.single.method, 'openUrl');
    await tester.tap(find.byTooltip('Remove').first);
    await tester.pumpAndSettle();
    expect(data.trip.value, hasLength(2));
  });

  testWidgets('packing items are checked, added and removed', (tester) async {
    final data = _data();
    await _open(tester, PackingScreen(data: data));
    expect(find.text('0 of 8 packed'), findsOneWidget);
    await _tap(tester, 'pack-water');
    expect(find.text('1 of 8 packed'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('packing-new')), ' Camera ');
    await _tap(tester, 'packing-add');
    expect(find.text('1 of 9 packed'), findsOneWidget);
    expect(data.packing.value.custom, ['Camera']);
    await tester.tap(find.byTooltip('Remove'));
    await tester.pumpAndSettle();
    expect(data.packing.value.custom, isEmpty);
    await _tap(tester, 'packing-reset');
    expect(find.text('0 of 8 packed'), findsOneWidget);
  });

  testWidgets('badges show what was earned', (tester) async {
    final data = _data();
    await data.rate('petra-demo', 5);
    await data.rate('stonehenge', 4);
    await _open(tester, BadgesScreen(data: data));
    expect(find.text('0 of 8 earned'), findsOneWidget);
    await data.rate('great-wall', 3);
    await tester.pumpAndSettle();
    expect(find.text('1 of 8 earned'), findsOneWidget);
  });

  testWidgets('notes can be shared', (tester) async {
    final links = _recordLinks(tester);
    final notes = VisitNotesController(MemoryKeyValueStore());
    addTearDown(notes.dispose);
    await notes.save('petra-demo', 'Hot day');
    await _open(
      tester,
      VisitNotesScreen(
        repository: LocalDestinationRepository.instance,
        controller: notes,
      ),
    );
    await _tap(tester, 'export-visit-notes');
    expect(links.single.method, 'share');
    expect((links.single.arguments as Map)['text'], 'Petra\nHot day');
  });

  testWidgets('restoring asks first and rejects wrong text', (tester) async {
    final data = _data();
    await data.trip.save(['petra-demo']);
    final backup = await data.createBackup();
    await data.trip.save(['stonehenge']);
    await _open(tester, BackupScreen(data: data));

    final input = find.byKey(const Key('backup-input'));
    await tester.enterText(input, 'not a backup');
    await tester.pumpAndSettle();
    await _tap(tester, 'backup-restore');
    await _tap(tester, 'backup-confirm');
    expect(find.textContaining('not a valid PastVoy backup'), findsOneWidget);
    expect(data.trip.value, ['stonehenge']);

    await tester.enterText(input, backup);
    await tester.pumpAndSettle();
    await _tap(tester, 'backup-restore');
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(data.trip.value, ['stonehenge']);
    await _tap(tester, 'backup-restore');
    await _tap(tester, 'backup-confirm');
    expect(data.trip.value, ['petra-demo']);
  });

  testWidgets('Home opens the tools and every tool opens', (tester) async {
    await tester.binding.setSurfaceSize(const Size(430, 1800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final locale = AppLocaleController(store: MemoryLocalePreferenceStore());
    addTearDown(locale.dispose);
    await tester.pumpWidget(
      TourGuyApp(localeController: locale, preferences: MemoryKeyValueStore()),
    );
    await tester.pumpAndSettle();
    await _tap(tester, 'open-toolbox');
    for (final tool in [
      'compare',
      'flashcards',
      'mixed-quiz',
      'trip',
      'packing',
      'badges',
      'quiz-history',
      'backup',
    ]) {
      await _tap(tester, 'tool-$tool');
      expect(find.byType(ToolboxScreen), findsNothing, reason: tool);
      expect(tester.takeException(), isNull, reason: tool);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }
  });
}
