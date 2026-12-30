/// One multiple-choice question about a destination.
///
/// Bundled questions are validated by `test/quiz_test.dart` (at least two
/// unique options and a valid [correctIndex]).
class QuizQuestion {
  const QuizQuestion({
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// Pure, UI-independent state of one quiz attempt.
///
/// Flow per question: [answer] once, then [next]. Answering twice or moving
/// on before answering is ignored, so double taps cannot inflate the score.
class QuizSession {
  QuizSession(this.questions)
    : assert(questions.isNotEmpty),
      _answers = List<int?>.filled(questions.length, null);

  final List<QuizQuestion> questions;
  final List<int?> _answers;
  int _index = 0;
  int _score = 0;
  int? _selected;
  bool _finished = false;

  int get index => _index;
  int get score => _score;
  int get total => questions.length;
  int? get selected => _selected;

  /// The option chosen for each question so far (`null` = not answered),
  /// for reviewing answers at the end.
  List<int?> get answers => List.unmodifiable(_answers);

  /// The questions answered incorrectly, for a practice round.
  List<QuizQuestion> get missedQuestions => [
    for (var i = 0; i < questions.length; i++)
      if (_answers[i] != null && _answers[i] != questions[i].correctIndex)
        questions[i],
  ];

  bool get answered => _selected != null;
  bool get finished => _finished;
  bool get isLastQuestion => _index == questions.length - 1;
  QuizQuestion get current => questions[_index];
  bool get answeredCorrectly =>
      _selected != null && _selected == current.correctIndex;

  /// Records the chosen option. Returns `false` if the answer was ignored.
  bool answer(int optionIndex) {
    if (_finished || answered) return false;
    if (optionIndex < 0 || optionIndex >= current.options.length) return false;
    _selected = optionIndex;
    _answers[_index] = optionIndex;
    if (optionIndex == current.correctIndex) _score++;
    return true;
  }

  /// Moves to the next question, or finishes after the last one.
  void next() {
    if (!answered || _finished) return;
    if (isLastQuestion) {
      _finished = true;
    } else {
      _index++;
      _selected = null;
    }
  }

  void restart() {
    _index = 0;
    _score = 0;
    _selected = null;
    _finished = false;
    _answers.fillRange(0, _answers.length, null);
  }
}
