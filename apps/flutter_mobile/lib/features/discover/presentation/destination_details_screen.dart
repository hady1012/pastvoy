import 'package:flutter/material.dart';

import '../../../core/media/network_media.dart';
import '../../../core/media/share_text.dart';
import '../../../l10n/app_localizations.dart';
import '../../experience/data/bundled_content_pack_repository.dart';
import '../../my_data/my_data.dart';
import '../../place_guide/presentation/place_guide_screen.dart';
import '../../quiz/data/local_quiz_repository.dart';
import '../../quiz/presentation/quiz_progress_controller.dart';
import '../../quiz/presentation/quiz_screen.dart';
import '../../recently_viewed/presentation/recently_viewed_controller.dart';
import '../../time_travel/data/time_travel_repository.dart';
import '../../time_travel/presentation/time_travel_screen.dart';
import '../../visit_notes/presentation/visit_notes_controller.dart';
import '../../visited/presentation/visited_places_controller.dart';
import '../../visit_notes/presentation/visit_notes_widgets.dart';
import '../data/destination_coordinates.dart';
import '../domain/destination.dart';
import 'saved_destinations_controller.dart';
import 'widgets/destination_artwork.dart';
import 'widgets/my_visit_card.dart';
import 'widgets/nearby_places.dart';

class DestinationDetailsScreen extends StatelessWidget {
  const DestinationDetailsScreen({
    required this.destination,
    this.validatedPack,
    super.key,
  });

  final Destination destination;
  final ValidatedContentPack? validatedPack;

  Future<void> _openDirections(BuildContext context, GeoPoint point) async {
    final message = AppLocalizations.of(context).directionsUnavailable;
    final opened = await ExternalLinkLauncher.open(point.directionsUri);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<void> _share(BuildContext context) async {
    final localizations = AppLocalizations.of(context);
    final point = DestinationCoordinates.of(destination.id);
    final text = localizations.shareDestinationText(
      destination.name,
      localizations.destinationLocation(
        destination.location,
        destination.country,
      ),
      point?.mapUri.toString() ?? '',
    );
    await shareText(context, text.trim());
  }

  void _startPreview(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        // Take Me Back plays the place's film: narrated history, then a
        // view where the visitor switches between periods.
        builder: (_) => TimeTravelScreen(destination: destination),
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
    final visited = VisitedPlacesScope.maybeOf(context);
    final myData = MyDataScope.maybeOf(context);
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
                IconButton(
                  key: const Key('share-destination'),
                  tooltip: localizations.shareDestination,
                  icon: const Icon(Icons.share_outlined),
                  onPressed: () => _share(context),
                ),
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
                        const SizedBox(height: 22),
                        Text(
                          destination.summary,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            key: const Key('take-me-back-cta'),
                            onPressed: () => _startPreview(context),
                            style: FilledButton.styleFrom(
                              minimumSize: const Size.fromHeight(56),
                            ),
                            icon: const Icon(Icons.play_circle_fill_rounded),
                            label: Text(localizations.takeMeBack),
                          ),
                        ),
                        if (DestinationCoordinates.of(destination.id)
                            case final point?) ...[
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              key: const Key('open-directions'),
                              onPressed: () => _openDirections(context, point),
                              icon: const Icon(Icons.directions_rounded),
                              label: Text(localizations.getDirections),
                            ),
                          ),
                        ],
                        if (TimeTravelRepository.supports(destination.id)) ...[
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              key: const Key('open-place-guide'),
                              onPressed: () => Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => PlaceGuideScreen(
                                    destination: destination,
                                  ),
                                ),
                              ),
                              icon: const Icon(Icons.question_answer_outlined),
                              label: Text(localizations.askPastVoy),
                            ),
                          ),
                        ],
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
                        if (visited != null) ...[
                          const SizedBox(height: 12),
                          _VisitedButton(
                            destinationId: destination.id,
                            controller: visited,
                          ),
                        ],
                        if (myData != null)
                          MyVisitCard(
                            destinationId: destination.id,
                            data: myData,
                            visited:
                                visited?.isVisited(destination.id) ?? false,
                          ),
                        if (visitNotes != null) ...[
                          const SizedBox(height: 26),
                          VisitNoteCard(
                            destination: destination,
                            controller: visitNotes,
                          ),
                        ],
                        const SizedBox(height: 26),
                        NearbyPlaces(destinationId: destination.id),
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

/// "I've been here" toggle for the places the user has visited.
class _VisitedButton extends StatelessWidget {
  const _VisitedButton({required this.destinationId, required this.controller});

  final String destinationId;
  final VisitedPlacesController controller;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final visited = controller.isVisited(destinationId);
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        key: const Key('toggle-visited'),
        onPressed: () async {
          final myData = MyDataScope.maybeOf(context);
          final ok = await controller.setVisited(
            destinationId,
            visited: !visited,
          );
          // A place that is no longer visited has no visit date either.
          if (ok && visited) await myData?.setVisitDate(destinationId, null);
          if (!ok && context.mounted) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(strings.visitedSaveFailed)));
          }
        },
        icon: Icon(
          visited
              ? Icons.check_circle_rounded
              : Icons.add_location_alt_outlined,
        ),
        label: Text(visited ? strings.visitedMarked : strings.visitedToggle),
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
