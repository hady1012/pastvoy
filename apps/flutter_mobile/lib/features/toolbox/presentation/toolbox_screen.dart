import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../history/presentation/history_search_screen.dart';
import '../../history/presentation/sites_timeline_screen.dart';
import '../../my_data/my_data.dart';
import '../../quiz/data/local_quiz_repository.dart';
import '../../quiz/domain/flashcard_deck.dart';
import '../../quiz/presentation/flashcards_screen.dart';
import '../../quiz/presentation/quiz_history_screen.dart';
import '../../quiz/presentation/quiz_screen.dart';
import 'backup_screen.dart';
import 'badges_screen.dart';
import 'compare_screen.dart';
import 'packing_screen.dart';
import 'tool_page.dart';
import 'trip_screen.dart';

/// The entry point of all travel tools. Tools that save something are only
/// listed when storage is available.
class ToolboxScreen extends StatelessWidget {
  const ToolboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final data = MyDataScope.maybeOf(context);
    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Text(text, style: Theme.of(context).textTheme.titleLarge),
    );
    Widget tool(
      String id,
      IconData icon,
      String title,
      Widget Function() page,
    ) => Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        key: Key('tool-$id'),
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () {
          // Built once per tap, so a rebuild cannot swap the questions
          // of a running mixed quiz.
          final opened = page();
          Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => opened));
        },
      ),
    );
    return ToolPage(
      title: strings.toolboxTitle,
      children: [
        heading(strings.toolboxLearn),
        tool(
          'search',
          Icons.manage_search_rounded,
          strings.historySearchTitle,
          HistorySearchScreen.new,
        ),
        tool(
          'timeline',
          Icons.timeline_rounded,
          strings.sitesTimelineTitle,
          SitesTimelineScreen.new,
        ),
        tool(
          'compare',
          Icons.compare_arrows_rounded,
          strings.compareTitle,
          CompareScreen.new,
        ),
        tool(
          'flashcards',
          Icons.style_outlined,
          strings.flashcardsTitle,
          FlashcardsScreen.new,
        ),
        tool(
          'mixed-quiz',
          Icons.shuffle_rounded,
          strings.mixedQuizTitle,
          () => QuizScreen(
            title: strings.mixedQuizTitle,
            questions: pickMixedQuiz(LocalQuizRepository.instance.allQuestions),
          ),
        ),
        if (data != null) ...[
          heading(strings.toolboxPlan),
          tool(
            'trip',
            Icons.route_rounded,
            strings.tripTitle,
            () => TripScreen(data: data),
          ),
          tool(
            'packing',
            Icons.luggage_outlined,
            strings.packingTitle,
            () => PackingScreen(data: data),
          ),
          heading(strings.toolboxMine),
          tool(
            'badges',
            Icons.workspace_premium_outlined,
            strings.badgesTitle,
            () => BadgesScreen(data: data),
          ),
          tool(
            'quiz-history',
            Icons.history_rounded,
            strings.quizHistoryTitle,
            () => QuizHistoryScreen(data: data),
          ),
          tool(
            'backup',
            Icons.save_outlined,
            strings.backupTitle,
            () => BackupScreen(data: data),
          ),
        ],
      ],
    );
  }
}
