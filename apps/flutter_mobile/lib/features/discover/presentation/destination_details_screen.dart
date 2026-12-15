import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../experience/presentation/take_me_back_screen.dart';
import '../../experience/data/bundled_content_pack_repository.dart';
import '../../quiz/data/local_quiz_repository.dart';
import '../../quiz/presentation/quiz_progress_controller.dart';
import '../../quiz/presentation/quiz_screen.dart';
import '../../recently_viewed/presentation/recently_viewed_controller.dart';
import '../../visit_notes/presentation/visit_notes_controller.dart';
import '../../visit_notes/presentation/visit_notes_widgets.dart';
import '../domain/destination.dart';
import 'saved_destinations_controller.dart';
import 'widgets/destination_artwork.dart';
import 'widgets/destination_card.dart';

class DestinationDetailsScreen extends StatelessWidget {
  const DestinationDetailsScreen({
    required this.destination,
    this.validatedPack,
    super.key,
  });

  final Destination destination;
  final ValidatedContentPack? validatedPack;

  void _startPreview(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TakeMeBackScreen(
          destination: destination,
          validatedPack: validatedPack,
        ),
      ),
    );
  }

  void _openQuiz(BuildContext context, QuizProgressController progress) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => QuizScreen(
          destination: destination,
          questions: LocalQuizRepository.instance.questionsFor(destination.id),
          progress: progress,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final saved = SavedDestinationsScope.maybeOf(context);
    final quizProgress = QuizProgressScope.maybeOf(context);
    final hasQuiz = LocalQuizRepository.instance.hasQuiz(destination.id);
    final bestScore = quizProgress?.bestScore(destination.id);
    final visitNotes = VisitNotesScope.maybeOf(context);
    final isSaved = saved?.contains(destination.id) ?? false;
    return RecordRecentVisit(
      destinationId: destination.id,
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar.large(
              title: Text(destination.name),
              pinned: true,
              expandedHeight: 300,
              actions: [
                if (saved != null)
                  IconButton(
                    key: const Key('toggle-saved-destination'),
                    tooltip: isSaved
                        ? localizations.removeSavedDestination
                        : localizations.saveDestination,
                    isSelected: isSaved,
                    icon: const Icon(Icons.bookmark_outline),
                    selectedIcon: const Icon(Icons.bookmark),
                    onPressed: saved.canChange
                        ? () async {
                            if (!await saved.setSaved(
                                  destination.id,
                                  saved: !isSaved,
                                ) &&
                                context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    localizations.savedDestinationWriteFailed,
                                  ),
                                ),
                              );
                            }
                          }
                        : null,
                  ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: DestinationArtwork(
                  destination: destination,
                  height: 300,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      20,
                      24,
                      20,
                      36,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const DemoContentBadge(),
                        const SizedBox(height: 18),
                        Text(
                          destination.name,
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          runSpacing: 8,
                          children: [
                            _Metadata(
                              icon: Icons.place_outlined,
                              label: localizations.destinationLocation(
                                destination.location,
                                destination.country,
                              ),
                            ),
                            _Metadata(
                              icon: Icons.history_edu_outlined,
                              label: destination.period,
                            ),
                          ],
                        ),
                        const SizedBox(height: 26),
                        Text(
                          localizations.aboutThisProfile,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          destination.summary,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 10),
                        Text(destination.description),
                        const SizedBox(height: 24),
                        Card(
                          color: Theme.of(context)
                              .colorScheme
                              .tertiaryContainer,
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.fact_check_outlined),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    localizations
                                        .demonstrationProfileDisclosure,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 26),
                        Text(
                          localizations.availableExperiences,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: destination.experiences
                              .map(
                                (experience) => Chip(
                                  avatar: const Icon(
                                    Icons.check_circle_outline,
                                    size: 18,
                                  ),
                                  label: Text(experience),
                                ),
                              )
                              .toList(),
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            key: const Key('take-me-back-cta'),
                            onPressed: () => _startPreview(context),
                            icon: const Icon(Icons.history_rounded),
                            label: Text(localizations.takeMeBack),
                          ),
                        ),
                        if (quizProgress != null && hasQuiz) ...[
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              key: const Key('open-quiz'),
                              onPressed: () => _openQuiz(context, quizProgress),
                              icon: const Icon(Icons.quiz_outlined),
                              label: Text(localizations.quizStart),
                            ),
                          ),
                          if (bestScore != null) ...[
                            const SizedBox(height: 6),
                            Text(
                              localizations.quizBestScore(
                                bestScore,
                                LocalQuizRepository.instance
                                    .questionsFor(destination.id)
                                    .length,
                              ),
                              key: const Key('quiz-best-on-details'),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ],
                        if (visitNotes != null) ...[
                          const SizedBox(height: 26),
                          VisitNoteCard(
                            destination: destination,
                            controller: visitNotes,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Metadata extends StatelessWidget {
  const _Metadata({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 7),
          Flexible(child: Text(label)),
        ],
      ),
    );
  }
}
