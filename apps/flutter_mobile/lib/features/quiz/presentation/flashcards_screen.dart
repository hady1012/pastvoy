import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../toolbox/presentation/tool_page.dart';
import '../data/local_quiz_repository.dart';
import '../domain/flashcard_deck.dart';

/// Study cards made from all quiz questions.
class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  FlashcardDeck _deck = _newDeck();

  static FlashcardDeck _newDeck() =>
      FlashcardDeck(LocalQuizRepository.instance.allQuestions);

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final theme = Theme.of(context);
    if (_deck.finished) {
      return ToolPage(
        title: strings.flashcardsTitle,
        children: [
          Text(strings.flashcardsDone, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => setState(() => _deck = _newDeck()),
            child: Text(strings.quizTryAgain),
          ),
        ],
      );
    }
    final card = _deck.current;
    return ToolPage(
      title: strings.flashcardsTitle,
      children: [
        Text(
          strings.flashcardsLeft(_deck.left),
          key: const Key('flashcards-left'),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(card.prompt, style: theme.textTheme.titleLarge),
                if (_deck.revealed) ...[
                  const Divider(height: 32),
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      card.options[card.correctIndex],
                      key: const Key('flashcard-answer'),
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(card.explanation),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (_deck.revealed) ...[
          FilledButton(
            key: const Key('flashcard-know'),
            onPressed: () => setState(_deck.know),
            child: Text(strings.flashcardsKnow),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            key: const Key('flashcard-again'),
            onPressed: () => setState(_deck.again),
            child: Text(strings.flashcardsAgain),
          ),
        ] else
          FilledButton(
            key: const Key('flashcard-show'),
            onPressed: () => setState(_deck.reveal),
            child: Text(strings.flashcardsShow),
          ),
      ],
    );
  }
}
