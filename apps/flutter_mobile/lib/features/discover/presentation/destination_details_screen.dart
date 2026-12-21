import 'package:flutter/material.dart';

import '../../../core/media/network_media.dart';
import '../../../l10n/app_localizations.dart';
import '../../experience/presentation/take_me_back_screen.dart';
import '../../experience/data/bundled_content_pack_repository.dart';
import '../../quiz/data/local_quiz_repository.dart';
import '../../quiz/presentation/quiz_progress_controller.dart';
import '../../quiz/presentation/quiz_screen.dart';
import '../../recently_viewed/presentation/recently_viewed_controller.dart';
import '../../time_travel/data/time_travel_repository.dart';
import '../../time_travel/presentation/time_travel_screen.dart';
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
        // Places with a time-travel film open it; the rest keep the
        // Take Me Back demonstration.
        builder: (_) => TimeTravelRepository.supports(destination.id)
            ? TimeTravelScreen(destination: destination)
            : TakeMeBackScreen(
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
            SliverAppBar(
              pinned: true,
              expandedHeight: 320,
              backgroundColor: destination.accent,
              foregroundColor: Colors.white,
              iconTheme: const IconThemeData(color: Colors.white),
              actionsIconTheme: const IconThemeData(color: Colors.white),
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
                titlePadding: const EdgeInsetsDirectional.only(
                  start: 56,
                  end: 16,
                  bottom: 14,
                ),
                title: Text(
                  destination.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    shadows: [Shadow(blurRadius: 8)],
                  ),
                ),
                background: DestinationArtwork(
                  destination: destination,
                  height: 320,
                  showCredit: false,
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
                        if (NetworkMedia.enabled &&
                            destination.photo != null) ...[
                          const SizedBox(height: 10),
                          Text(
                            localizations.photoCredit(
                              destination.photo!.credit,
                            ),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                        if (TimeTravelRepository.supports(destination.id)) ...[
                          const SizedBox(height: 22),
                          _TimeTravelCard(destination: destination),
                        ] else if (destination.video360 != null) ...[
                          const SizedBox(height: 22),
                          _Video360Card(
                            destination: destination,
                            video: destination.video360!,
                          ),
                        ],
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

class _TimeTravelCard extends StatelessWidget {
  const _TimeTravelCard({required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [
            Color.lerp(destination.accent, Colors.black, 0.45)!,
            destination.accent,
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(36),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.history_toggle_off_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    localizations.timeTravelTitle,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              localizations.timeTravelBody,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white.withAlpha(230),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                key: const Key('play-time-travel'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: destination.accent,
                ),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => TimeTravelScreen(destination: destination),
                  ),
                ),
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(localizations.playTimeTravelFilm),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Video360Card extends StatelessWidget {
  const _Video360Card({required this.destination, required this.video});

  final Destination destination;
  final Destination360Video video;

  Future<void> _open(BuildContext context) async {
    final localizations = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    if (await ExternalLinkLauncher.open(video.watchUri)) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            localizations.video360Unavailable(video.watchUri.toString()),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [
            Color.lerp(destination.accent, Colors.black, 0.35)!,
            destination.accent,
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(36),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.threesixty_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    localizations.video360Title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              localizations.video360Body(video.channel),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white.withAlpha(230),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                key: const Key('watch-360-video'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: destination.accent,
                ),
                onPressed: () => _open(context),
                icon: const Icon(Icons.vrpano_rounded),
                label: Text(localizations.watch360Video),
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
