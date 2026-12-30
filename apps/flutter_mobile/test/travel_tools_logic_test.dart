import 'dart:convert';
import 'dart:math';

import 'package:flutter_mobile/core/storage/key_value_store.dart';
import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';
import 'package:flutter_mobile/features/history/domain/place_facts.dart';
import 'package:flutter_mobile/features/my_data/my_data.dart';
import 'package:flutter_mobile/features/quiz/data/local_quiz_repository.dart';
import 'package:flutter_mobile/features/quiz/domain/flashcard_deck.dart';
import 'package:flutter_mobile/features/time_travel/data/time_travel_repository.dart';
import 'package:flutter_mobile/features/toolbox/domain/badges.dart';
import 'package:flutter_mobile/features/toolbox/domain/trip_route.dart';
import 'package:flutter_mobile/features/visit_notes/presentation/visit_notes_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('history facts', () {
    test('five facts per place, without the film instruction', () async {
      final places = await TimeTravelRepository().loadAll();
      final facts = placeFacts(places, 'en');
      expect(facts, hasLength(60));
      expect(facts.where((f) => f.text.contains('switch')), isEmpty);
    });

    test('the daily fact stays for a day and then changes', () async {
      final facts = placeFacts(await TimeTravelRepository().loadAll(), 'en');
      final morning = factForDay(facts, DateTime(2027, 3, 1, 6));
      expect(factForDay(facts, DateTime(2027, 3, 1, 23)), same(morning));
      expect(factForDay(facts, DateTime(2027, 3, 2)), isNot(same(morning)));
      expect(factForDay(facts, DateTime(2020)), isNotNull);
      expect(factForDay(const [], DateTime(2027)), isNull);
    });

    test('search needs every word and also matches the place name', () async {
      final facts = placeFacts(await TimeTravelRepository().loadAll(), 'en');
      String name(String id) => LocalDestinationRepository.instance.destinations
          .firstWhere((d) => d.id == id)
          .name;
      expect(
        searchFacts(facts, 'petra earthquake', name).single.destinationId,
        'petra-demo',
      );
      expect(searchFacts(facts, 'petra vesuvius', name), isEmpty);
      expect(searchFacts(facts, '   ', name), isEmpty);
    });

    test('every past period has a year in the right order', () async {
      for (final place in await TimeTravelRepository().loadAll()) {
        final past = place.periods.where((p) => p.id != 'today').toList();
        final years = [
          for (final period in past) startYear(place.destinationId, period.id),
        ];
        expect(years, everyElement(isNotNull), reason: place.destinationId);
        expect(years[0]! < years[1]!, isTrue, reason: place.destinationId);
        expect(oldestYear(place.destinationId), years[0]);
      }
    });
  });

  group('trip', () {
    test('distances are realistic', () {
      expect(
        distanceBetween('jerusalem-demo', 'caesarea-demo'),
        closeTo(86, 3),
      );
      expect(
        distanceBetween('colosseum-demo', 'pompeii-ruins'),
        closeTo(210, 10),
      );
      expect(distanceBetween('petra-demo', 'unknown'), isNull);
    });

    test('nearest places come first', () {
      final near = nearestPlaces('jerusalem-demo');
      expect(near.map((e) => e.$1).take(2).toSet(), {
        'jerash-ruins',
        'caesarea-demo',
      });
      expect(near, hasLength(3));
    });

    test('the trip length adds up the distances', () {
      expect(routeLength(const ['petra-demo']), 0);
      final there = distanceBetween('petra-demo', 'stonehenge')!;
      expect(
        routeLength(const ['petra-demo', 'stonehenge', 'petra-demo']),
        closeTo(there * 2, 0.001),
      );
    });

    test('the map link has the stops in between as waypoints', () {
      expect(tripMapUri(const ['petra-demo']), isNull);
      final uri = tripMapUri(const [
        'petra-demo',
        'jerusalem-demo',
        'caesarea-demo',
      ])!;
      expect(uri.queryParameters['origin'], '30.3285,35.4444');
      expect(uri.queryParameters['waypoints'], '31.7767,35.2345');
    });
  });

  test('flashcards repeat until every card is known', () {
    final deck = FlashcardDeck(
      LocalQuizRepository.instance.questionsFor('petra-demo'),
      random: Random(1),
    );
    final first = deck.current;
    deck.know();
    expect(deck.left, 3, reason: 'the answer must be shown first');
    deck
      ..reveal()
      ..again();
    expect(deck.left, 3);
    expect(deck.current, isNot(first));
    while (!deck.finished) {
      deck
        ..reveal()
        ..know();
    }
    expect(deck.left, 0);
  });

  test('the mixed quiz has ten different questions', () {
    final all = LocalQuizRepository.instance.allQuestions;
    expect(all, hasLength(36));
    final quiz = pickMixedQuiz(all, random: Random(2));
    expect(quiz.toSet(), hasLength(10));
  });

  test('badges follow the progress', () {
    const none = BadgeProgress();
    expect(TravelBadge.values.where(none.has), isEmpty);
    const some = BadgeProgress(
      places: 12,
      visited: 5,
      notes: 1,
      quizzesFinished: 2,
      perfectQuizzes: 1,
      ratings: 2,
    );
    expect(TravelBadge.values.where(some.has), [
      TravelBadge.firstVisit,
      TravelBadge.fiveVisits,
      TravelBadge.firstNote,
      TravelBadge.firstQuiz,
      TravelBadge.perfectQuiz,
    ]);
  });

  group('MyData', () {
    test('saves and restores every kind of data', () async {
      final store = MemoryKeyValueStore();
      final first = MyData(store);
      addTearDown(first.dispose);
      await first.addQuizAttempt(
        QuizAttempt(
          quizId: 'petra-demo',
          score: 2,
          total: 3,
          finishedAt: DateTime(2027),
        ),
      );
      await first.setVisitDate('petra-demo', DateTime(2026, 5, 4));
      await first.rate('petra-demo', 4);
      await first.trip.save(['petra-demo', 'stonehenge']);
      await first.packing.save(
        const PackingState(packed: {'water'}, custom: ['Camera']),
      );

      final second = MyData(store);
      addTearDown(second.dispose);
      await second.load();
      expect(second.quizHistory.value.single.score, 2);
      expect(second.visitDates.value['petra-demo'], DateTime(2026, 5, 4));
      expect(second.ratings.value, {'petra-demo': 4});
      expect(second.trip.value, ['petra-demo', 'stonehenge']);
      expect(second.packing.value.packed, {'water'});
      expect(second.packing.value.custom, ['Camera']);

      await second.rate('petra-demo', 4);
      expect(second.ratings.value, isEmpty);
      await second.setVisitDate('petra-demo', null);
      expect(second.visitDates.value, isEmpty);
    });

    test('damaged data and failed writes are safe', () async {
      final store = MemoryKeyValueStore({
        'pastvoy.trip_v1': '{"not": "a list"}',
        'pastvoy.ratings_v1': 'broken',
      });
      final data = MyData(store);
      addTearDown(data.dispose);
      await data.load();
      expect(data.trip.value, isEmpty);
      expect(data.ratings.value, isEmpty);
      store.failWrite = true;
      expect(await data.rate('petra-demo', 3), isFalse);
      expect(data.ratings.value, isEmpty);
    });

    test('the history keeps the newest fifty quizzes', () async {
      final data = MyData(MemoryKeyValueStore());
      addTearDown(data.dispose);
      for (var i = 0; i < 55; i++) {
        await data.addQuizAttempt(
          QuizAttempt(
            quizId: 'q$i',
            score: 1,
            total: 3,
            finishedAt: DateTime(2027),
          ),
        );
      }
      expect(data.quizHistory.value, hasLength(50));
      expect(data.quizHistory.value.first.quizId, 'q54');
    });

    test('a backup moves everything to another phone', () async {
      final oldStore = MemoryKeyValueStore({
        VisitNotesController.storageKey: '{"petra-demo":"Hot day"}',
      });
      final old = MyData(oldStore);
      addTearDown(old.dispose);
      await old.trip.save(['petra-demo']);
      final backup = await old.createBackup();

      var reloaded = false;
      final newStore = MemoryKeyValueStore({'pastvoy.ratings_v1': '{"x":1}'});
      final fresh = MyData(newStore, onRestored: () async => reloaded = true);
      addTearDown(fresh.dispose);
      await fresh.load();
      expect(await fresh.restoreBackup(backup), isTrue);
      expect(fresh.trip.value, ['petra-demo']);
      expect(fresh.ratings.value, isEmpty);
      expect(
        newStore.values[VisitNotesController.storageKey],
        contains('Hot day'),
      );
      expect(reloaded, isTrue);
    });

    test('a restore that cannot be saved keeps the old data', () async {
      final store = MemoryKeyValueStore();
      final data = MyData(store);
      addTearDown(data.dispose);
      await data.trip.save(['stonehenge']);
      final backup = await data.createBackup();
      await data.trip.save(['petra-demo']);
      store.failWrite = true;
      expect(await data.restoreBackup(backup), isFalse);
      expect(data.trip.value, ['petra-demo']);
      expect(store.values['pastvoy.trip_v1'], contains('petra-demo'));
    });

    test('a wrong backup changes nothing', () async {
      final store = MemoryKeyValueStore();
      final data = MyData(store);
      addTearDown(data.dispose);
      await data.trip.save(['petra-demo']);
      final before = {...store.values};
      for (final text in [
        '',
        'hello',
        '[]',
        '{"app":"Other","version":1,"data":{}}',
        jsonEncode({
          'app': 'PastVoy',
          'version': 1,
          'data': {'some.other.key': '1'},
        }),
        jsonEncode({
          'app': 'PastVoy',
          'version': 1,
          'data': {'pastvoy.trip_v1': '{"bad":true}'},
        }),
      ]) {
        expect(await data.restoreBackup(text), isFalse, reason: text);
      }
      expect(store.values, before);
    });
  });
}
