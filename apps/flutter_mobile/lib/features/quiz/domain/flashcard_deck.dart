import 'dart:math';

import 'quiz.dart';

/// Study cards made from quiz questions. A card leaves the deck when the user
/// knows it; otherwise it goes to the bottom and comes back later.
class FlashcardDeck {
  FlashcardDeck(List<QuizQuestion> questions, {Random? random})
    : _cards = [...questions]..shuffle(random);

  final List<QuizQuestion> _cards;
  bool _revealed = false;

  int get left => _cards.length;
  bool get finished => _cards.isEmpty;
  bool get revealed => _revealed;
  QuizQuestion get current => _cards.first;

  void reveal() => _revealed = true;

  void know() {
    if (!_revealed || finished) return;
    _cards.removeAt(0);
    _revealed = false;
  }

  void again() {
    if (!_revealed || finished) return;
    _cards.add(_cards.removeAt(0));
    _revealed = false;
  }
}

/// [count] different questions picked at random from [questions].
List<QuizQuestion> pickMixedQuiz(
  List<QuizQuestion> questions, {
  int count = 10,
  Random? random,
}) => ([...questions]..shuffle(random)).take(count).toList();
