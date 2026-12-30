import 'dart:async';

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../discover/domain/destination.dart';
import '../../my_data/my_data.dart';
import '../domain/quiz.dart';
import 'quiz_progress_controller.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    required this.questions,
    this.destination,
    this.title,
    this.progress,
    super.key,
  }) : assert(destination != null || title != null);

  /// Null for a quiz about several places, which then needs a [title] and
  /// has no best score.
  final Destination? destination;
  final String? title;
  final List<QuizQuestion> questions;
  final QuizProgressController? progress;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late QuizSession _session = QuizSession(widget.questions);
  bool _newBest = false;

  /// True while repeating only the missed questions. Practice rounds are
  /// shorter than the quiz, so their score never counts as a best score.
  bool _practising = false;

  void _answer(int option) {
    setState(() => _session.answer(option));
  }

  Future<void> _next() async {
    setState(_session.next);
    if (!_session.finished || _practising) return;
    final destination = widget.destination;
    final history = MyDataScope.maybeOf(context)?.addQuizAttempt(
      QuizAttempt(
        quizId: destination?.id ?? QuizAttempt.mixedQuizId,
        score: _session.score,
        total: _session.total,
        finishedAt: DateTime.now(),
      ),
    );
    if (history != null) unawaited(history);
    final progress = widget.progress;
    if (progress == null || destination == null) return;
    final newBest = await progress.recordScore(destination.id, _session.score);
    if (mounted) setState(() => _newBest = newBest);
  }

  void _restart() {
    setState(() {
      _session = QuizSession(widget.questions);
      _practising = false;
      _newBest = false;
    });
  }

  /// Starts a new session with only the missed questions.
  void _practiseMistakes() {
    setState(() {
      _session = QuizSession(_session.missedQuestions);
      _practising = true;
      _newBest = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title ?? strings.quizTitle(widget.destination!.name),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: _session.finished
                  ? _buildResult(context, strings)
                  : _buildQuestion(context, strings),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildQuestion(BuildContext context, AppLocalizations strings) {
    final theme = Theme.of(context);
    final question = _session.current;
    return [
      if (_practising) ...[
        Text(
          strings.quizPracticeRound,
          key: const Key('quiz-practice-round'),
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
      ],
      Text(
        strings.quizQuestionProgress(_session.index + 1, _session.total),
        key: const Key('quiz-progress'),
        style: theme.textTheme.labelLarge,
      ),
      const SizedBox(height: 8),
      LinearProgressIndicator(
        value: (_session.index + (_session.answered ? 1 : 0)) / _session.total,
      ),
      const SizedBox(height: 20),
      Text(question.prompt, style: theme.textTheme.headlineSmall),
      const SizedBox(height: 16),
      for (var i = 0; i < question.options.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _OptionButton(
            key: Key('quiz-option-$i'),
            label: question.options[i],
            state: _optionState(i),
            onPressed: _session.answered ? null : () => _answer(i),
          ),
        ),
      if (_session.answered) ...[
        const SizedBox(height: 8),
        Card(
          key: const Key('quiz-feedback'),
          color: _session.answeredCorrectly
              ? theme.colorScheme.secondaryContainer
              : theme.colorScheme.errorContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _session.answeredCorrectly
                      ? strings.quizCorrect
                      : strings.quizIncorrect(
                          question.options[question.correctIndex],
                        ),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(question.explanation),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          key: const Key('quiz-next'),
          onPressed: () => unawaited(_next()),
          child: Text(
            _session.isLastQuestion ? strings.quizSeeResults : strings.quizNext,
          ),
        ),
      ],
      const SizedBox(height: 24),
      Text(strings.quizDisclosure, style: theme.textTheme.bodySmall),
    ];
  }

  _OptionState _optionState(int index) {
    if (!_session.answered) return _OptionState.idle;
    if (index == _session.current.correctIndex) return _OptionState.correct;
    if (index == _session.selected) return _OptionState.wrong;
    return _OptionState.idle;
  }

  List<Widget> _buildResult(BuildContext context, AppLocalizations strings) {
    final theme = Theme.of(context);
    final destination = widget.destination;
    final best = _practising || destination == null
        ? null
        : widget.progress?.bestScore(destination.id);
    final missed = _session.missedQuestions.length;
    return [
      const SizedBox(height: 24),
      Icon(
        _session.score == _session.total
            ? Icons.emoji_events_rounded
            : Icons.school_rounded,
        size: 72,
        color: theme.colorScheme.primary,
      ),
      const SizedBox(height: 16),
      Text(
        strings.quizResultTitle,
        style: theme.textTheme.headlineMedium,
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 8),
      Text(
        strings.quizScore(_session.score, _session.total),
        key: const Key('quiz-score'),
        style: theme.textTheme.titleLarge,
        textAlign: TextAlign.center,
      ),
      if (_newBest) ...[
        const SizedBox(height: 8),
        Text(
          strings.quizNewBest,
          key: const Key('quiz-new-best'),
          textAlign: TextAlign.center,
        ),
      ] else if (best != null) ...[
        const SizedBox(height: 8),
        Text(
          strings.quizBestScore(best, _session.total),
          textAlign: TextAlign.center,
        ),
      ],
      const SizedBox(height: 24),
      Text(
        strings.quizReviewTitle,
        key: const Key('quiz-review'),
        style: theme.textTheme.titleMedium,
      ),
      const SizedBox(height: 8),
      for (var i = 0; i < _session.total; i++)
        _ReviewCard(
          key: Key('quiz-review-$i'),
          question: _session.questions[i],
          chosen: _session.answers[i],
        ),
      const SizedBox(height: 20),
      if (missed > 0) ...[
        FilledButton.tonalIcon(
          key: const Key('quiz-practise-mistakes'),
          onPressed: _practiseMistakes,
          icon: const Icon(Icons.fitness_center_rounded),
          label: Text(strings.quizPractiseMistakes(missed)),
        ),
        const SizedBox(height: 10),
      ],
      FilledButton.icon(
        key: const Key('quiz-restart'),
        onPressed: _restart,
        icon: const Icon(Icons.replay_rounded),
        label: Text(strings.quizTryAgain),
      ),
      const SizedBox(height: 10),
      OutlinedButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(
          destination == null
              ? MaterialLocalizations.of(context).closeButtonLabel
              : strings.quizBackToDestination,
        ),
      ),
    ];
  }
}

enum _OptionState { idle, correct, wrong }

/// One question in the end-of-quiz review: the user's answer, the correct
/// one when they differ, and the explanation.
class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.question, required this.chosen, super.key});

  final QuizQuestion question;
  final int? chosen;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final correct = chosen == question.correctIndex;
    final answer = chosen == null ? '-' : question.options[chosen!];
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  correct ? Icons.check_circle_rounded : Icons.cancel_rounded,
                  color: correct
                      ? Colors.green.shade700
                      : theme.colorScheme.error,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    question.prompt,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(strings.quizYourAnswer(answer)),
            if (!correct)
              Text(
                strings.quizCorrectAnswer(
                  question.options[question.correctIndex],
                ),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            if (question.explanation.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(question.explanation, style: theme.textTheme.bodySmall),
            ],
          ],
        ),
      ),
    );
  }
}

class _OptionButton extends StatelessWidget {
  const _OptionButton({
    required this.label,
    required this.state,
    required this.onPressed,
    super.key,
  });

  final String label;
  final _OptionState state;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final (Color? background, IconData? icon) = switch (state) {
      _OptionState.correct => (
        colors.secondaryContainer,
        Icons.check_circle_rounded,
      ),
      _OptionState.wrong => (colors.errorContainer, Icons.cancel_rounded),
      _OptionState.idle => (null, null),
    };
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        alignment: AlignmentDirectional.centerStart,
        backgroundColor: background,
        disabledBackgroundColor: background,
        disabledForegroundColor: colors.onSurface,
      ),
      onPressed: onPressed,
      child: Row(
        children: [
          Expanded(child: Text(label)),
          if (icon != null) Icon(icon),
        ],
      ),
    );
  }
}
