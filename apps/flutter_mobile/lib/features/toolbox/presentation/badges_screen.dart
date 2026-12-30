import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../discover/data/local_destination_repository.dart';
import '../../my_data/my_data.dart';
import '../../quiz/data/local_quiz_repository.dart';
import '../../quiz/presentation/quiz_progress_controller.dart';
import '../../visit_notes/presentation/visit_notes_controller.dart';
import '../../visited/presentation/visited_places_controller.dart';
import '../domain/badges.dart';
import 'tool_page.dart';

/// Which badges the user has earned and what is needed for the others.
class BadgesScreen extends StatelessWidget {
  const BadgesScreen({required this.data, super.key});

  final MyData data;

  /// Collects the numbers the badges depend on from all saved data.
  BadgeProgress _progress(BuildContext context) {
    final places = LocalDestinationRepository.instance.destinations;
    final scores = QuizProgressScope.maybeOf(context);
    int? best(String id) => scores?.bestScore(id);
    final attempted = places.where((place) => best(place.id) != null).length;
    final history = data.quizHistory.value.length;
    return BadgeProgress(
      places: places.length,
      visited: VisitedPlacesScope.maybeOf(context)?.count ?? 0,
      notes: VisitNotesScope.maybeOf(context)?.count ?? 0,
      // The history can be cleared; best scores remain.
      quizzesFinished: history > attempted ? history : attempted,
      perfectQuizzes: places
          .where(
            (place) =>
                best(place.id) ==
                LocalQuizRepository.instance.questionsFor(place.id).length,
          )
          .length,
      ratings: data.ratings.value.length,
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([data.quizHistory, data.ratings]),
    builder: (context, _) {
      final strings = AppLocalizations.of(context);
      final colors = Theme.of(context).colorScheme;
      final progress = _progress(context);
      return ToolPage(
        title: strings.badgesTitle,
        children: [
          Text(
            strings.badgesProgress(
              TravelBadge.values.where(progress.has).length,
              TravelBadge.values.length,
            ),
            key: const Key('badges-progress'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          for (final badge in TravelBadge.values)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                key: Key('badge-${badge.name}'),
                leading: Icon(
                  progress.has(badge)
                      ? Icons.workspace_premium_rounded
                      : Icons.lock_outline_rounded,
                  color: progress.has(badge) ? colors.primary : colors.outline,
                ),
                title: Text(switch (badge) {
                  TravelBadge.firstVisit => strings.badgeFirstVisit,
                  TravelBadge.fiveVisits => strings.badgeFiveVisits,
                  TravelBadge.allVisits => strings.badgeAllVisits,
                  TravelBadge.firstNote => strings.badgeFirstNote,
                  TravelBadge.firstQuiz => strings.badgeFirstQuiz,
                  TravelBadge.perfectQuiz => strings.badgePerfectQuiz,
                  TravelBadge.allQuizzes => strings.badgeAllQuizzes,
                  TravelBadge.threeRatings => strings.badgeThreeRatings,
                }),
                trailing: progress.has(badge)
                    ? const Icon(Icons.check_rounded)
                    : null,
              ),
            ),
        ],
      );
    },
  );
}
