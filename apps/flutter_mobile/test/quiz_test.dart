import 'package:flutter/material.dart';
import 'package:flutter_mobile/app/tourguy_app.dart';
import 'package:flutter_mobile/core/localization/app_locale_controller.dart';
import 'package:flutter_mobile/core/storage/key_value_store.dart';
import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';
import 'package:flutter_mobile/features/quiz/data/local_quiz_repository.dart';
import 'package:flutter_mobile/features/quiz/domain/quiz.dart';
import 'package:flutter_mobile/features/quiz/presentation/quiz_progress_controller.dart';
import 'package:flutter_mobile/features/quiz/presentation/quiz_screen.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/reveal.dart';

const _questions = [
  QuizQuestion(
    prompt: 'Q1',
    options: ['a', 'b'],
    correctIndex: 0,
    explanation: 'e1',
  ),
  QuizQuestion(
    prompt: 'Q2',
    options: ['a', 'b', 'c'],
    correctIndex: 2,
    explanation: 'e2',
  ),
];

void main() {
  group('QuizSession', () {
    test('scores answers and finishes after the last question', () {
      final session = QuizSession(_questions);
      expect(session.total, 2);
      expect(session.answer(0), isTrue);
      expect(session.answeredCorrectly, isTrue);
      session.next();
      expect(session.index, 1);
      expect(session.answer(1), isTrue);
      expect(session.answeredCorrectly, isFalse);
      expect(session.isLastQuestion, isTrue);
      session.next();
      expect(session.finished, isTrue);
      expect(session.score, 1);
    });

    test('ignores double answers, invalid options and early next', () {
      final session = QuizSession(_questions);
      session.next();
      expect(session.index, 0);
      expect(session.answer(5), isFalse);
      expect(session.answer(0), isTrue);
      expect(session.answer(0), isFalse);
      expect(session.score, 1);
    });

    test('restart clears progress', () {
      final session = QuizSession(_questions)
        ..answer(0)
        ..next()
        ..answer(2)
        ..next();
      expect(session.finished, isTrue);
      session.restart();
      expect(session.finished, isFalse);
      expect(session.index, 0);
      expect(session.score, 0);
      expect(session.answered, isFalse);
    });
  });

  test('every destination has a valid bundled quiz', () {
    for (final destination
        in LocalDestinationRepository.instance.destinations) {
      final questions = LocalQuizRepository.instance.questionsFor(
        destination.id,
      );
      expect(questions, hasLength(3), reason: destination.id);
      for (final question in questions) {
        expect(question.options.toSet(), hasLength(question.options.length));
        expect(question.correctIndex, lessThan(question.options.length));
      }
    }
  });

  group('QuizProgressController', () {
    test('keeps only the best score and survives restarts', () async {
      final store = MemoryKeyValueStore();
      final first = QuizProgressController(store);
      addTearDown(first.dispose);
      await first.load();
      expect(await first.recordScore('petra-demo', 1), isTrue);
      expect(await first.recordScore('petra-demo', 1), isFalse);
      expect(await first.recordScore('petra-demo', 0), isFalse);
      expect(await first.recordScore('petra-demo', 3), isTrue);

      final restored = QuizProgressController(store);
      addTearDown(restored.dispose);
      await restored.load();
      expect(restored.bestScore('petra-demo'), 3);
      expect(restored.bestScore('caesarea-demo'), isNull);
    });

    test('corrupt data and failed writes are handled safely', () async {
      final store = MemoryKeyValueStore({
        QuizProgressController.storageKey: 'not json',
      });
      final controller = QuizProgressController(store);
      addTearDown(controller.dispose);
      await controller.load();
      expect(controller.bestScore('petra-demo'), isNull);
      store.failWrite = true;
      expect(await controller.recordScore('petra-demo', 2), isFalse);
      expect(controller.bestScore('petra-demo'), isNull);
    });
  });

  test('the session remembers each answer for the review', () {
    final questions = LocalQuizRepository.instance.questionsFor(
      'caesarea-demo',
    );
    final session = QuizSession(questions);
    final wrong = (questions[0].correctIndex + 1) % questions[0].options.length;
    session.answer(wrong);
    session.next();
    session.answer(questions[1].correctIndex);
    expect(session.answers, [wrong, questions[1].correctIndex, null]);
    session.restart();
    expect(session.answers, [null, null, null]);
  });

  test('missedQuestions holds only the wrong answers', () {
    final questions = LocalQuizRepository.instance.questionsFor('petra-demo');
    final session = QuizSession(questions);
    expect(session.missedQuestions, isEmpty);
    session
      ..answer(questions[0].correctIndex)
      ..next()
      ..answer(
        (questions[1].correctIndex + 1) % questions[1].options.length,
      );
    expect(session.missedQuestions, [questions[1]]);
  });

  testWidgets('practising a mistake keeps the best score', (tester) async {
    await tester.binding.setSurfaceSize(const Size(430, 1600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final destination = LocalDestinationRepository.instance.destinations
        .firstWhere((item) => item.id == 'petra-demo');
    final questions = LocalQuizRepository.instance.questionsFor('petra-demo');
    final progress = QuizProgressController(MemoryKeyValueStore());
    addTearDown(progress.dispose);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: QuizScreen(
          destination: destination,
          questions: questions,
          progress: progress,
        ),
      ),
    );

    Future<void> choose(int option) async {
      await tester.tap(find.byKey(Key('quiz-option-$option')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('quiz-next')));
      await tester.pumpAndSettle();
    }

    await choose((questions[0].correctIndex + 1) % questions[0].options.length);
    await choose(questions[1].correctIndex);
    await choose(questions[2].correctIndex);
    expect(progress.bestScore('petra-demo'), 2);

    final practise = find.byKey(const Key('quiz-practise-mistakes'));
    await tester.ensureVisible(practise);
    await tester.pumpAndSettle();
    await tester.tap(practise);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('quiz-practice-round')), findsOneWidget);
    expect(find.text('Question 1 of 1'), findsOneWidget);
    expect(find.text(questions[0].prompt), findsOneWidget);

    await choose(questions[0].correctIndex);
    expect(find.text('You scored 1 out of 1'), findsOneWidget);
    expect(practise, findsNothing);
    expect(progress.bestScore('petra-demo'), 2);

    await tester.tap(find.byKey(const Key('quiz-restart')));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 3'), findsOneWidget);
  });

  testWidgets('quiz journey from destination details stores a best score', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(430, 932));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final store = MemoryKeyValueStore();
    final locale = AppLocaleController(store: MemoryLocalePreferenceStore());
    addTearDown(locale.dispose);
    await tester.pumpWidget(
      TourGuyApp(localeController: locale, preferences: store),
    );
    await tester.pumpAndSettle();

    final caesarea = find.text('Caesarea').first;
    await reveal(tester, caesarea, delta: 260);
    await tester.tap(caesarea);
    await tester.pumpAndSettle();

    final openQuiz = find.byKey(const Key('open-quiz'));
    await reveal(tester, openQuiz, delta: 200);
    await tester.tap(openQuiz);
    await tester.pumpAndSettle();
    expect(find.text('Caesarea quiz'), findsOneWidget);
    expect(find.text('Question 1 of 3'), findsOneWidget);

    final questions = LocalQuizRepository.instance.questionsFor(
      'caesarea-demo',
    );
    for (var i = 0; i < questions.length; i++) {
      await tester.tap(
        find.byKey(Key('quiz-option-${questions[i].correctIndex}')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Correct!'), findsOneWidget);
      final next = find.byKey(const Key('quiz-next'));
      await reveal(tester, next, delta: 120);
      await tester.tap(next);
      await tester.pumpAndSettle();
    }

    expect(find.text('You scored 3 out of 3'), findsOneWidget);
    // The review lists every question with the chosen answer.
    final review = find.byKey(const Key('quiz-review-2'));
    await reveal(tester, review, delta: 200);
    expect(find.byKey(const Key('quiz-review')), findsOneWidget);
    expect(
      find.text(
        'Your answer: ${questions[2].options[questions[2].correctIndex]}',
      ),
      findsOneWidget,
    );
    expect(find.byKey(const Key('quiz-new-best')), findsOneWidget);
    expect(store.values[QuizProgressController.storageKey], contains('3'));

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('quiz-best-on-details')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
