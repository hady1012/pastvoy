import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../discover/data/local_destination_repository.dart';
import '../../my_data/my_data.dart';
import '../../toolbox/presentation/tool_page.dart';

/// The quizzes the user has finished, newest first.
class QuizHistoryScreen extends StatelessWidget {
  const QuizHistoryScreen({required this.data, super.key});

  final MyData data;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: data.quizHistory,
    builder: (context, _) {
      final attempts = data.quizHistory.value;
      final strings = AppLocalizations.of(context);
      final material = MaterialLocalizations.of(context);
      return ToolPage(
        title: strings.quizHistoryTitle,
        children: [
          if (attempts.isEmpty) Text(strings.quizHistoryEmpty),
          for (final attempt in attempts)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Icon(
                  attempt.score == attempt.total
                      ? Icons.emoji_events_rounded
                      : Icons.quiz_outlined,
                ),
                title: Text(
                  LocalDestinationRepository.instance
                          .byId(attempt.quizId)
                          ?.name ??
                      strings.mixedQuizTitle,
                ),
                subtitle: Text(material.formatShortDate(attempt.finishedAt)),
                trailing: Text('${attempt.score} / ${attempt.total}'),
              ),
            ),
          if (attempts.isNotEmpty) ...[
            const SizedBox(height: 12),
            OutlinedButton(
              key: const Key('quiz-history-clear'),
              onPressed: () =>
                  reportFailedSave(context, data.quizHistory.save(const [])),
              child: Text(strings.quizHistoryClear),
            ),
          ],
        ],
      );
    },
  );
}
