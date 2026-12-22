import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../discover/data/local_destination_repository.dart';
import '../../../discover/presentation/destination_details_screen.dart';
import '../../../experience/data/bundled_content_pack_repository.dart';
import '../../../recently_viewed/presentation/recently_viewed_controller.dart';
import '../../../visit_notes/presentation/visit_notes_controller.dart';
import '../../../visit_notes/presentation/visit_notes_widgets.dart';
import '../../../visited/presentation/visited_places_controller.dart';

/// Home section with the user's personal history: recently viewed
/// destinations and the visit notes entry point.
class YourJourneySection extends StatelessWidget {
  const YourJourneySection({
    required this.repository,
    this.validatedPack,
    super.key,
  });

  final LocalDestinationRepository repository;
  final ValidatedContentPack? validatedPack;

  @override
  Widget build(BuildContext context) {
    final notes = VisitNotesScope.maybeOf(context);
    final recent = RecentlyViewedScope.maybeOf(context);
    final visited = VisitedPlacesScope.maybeOf(context);
    if (notes == null && recent == null && visited == null) {
      return const SizedBox.shrink();
    }
    final strings = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final catalog = {for (final item in repository.destinations) item.id: item};
    final recentDestinations = (recent?.ids ?? const <String>[])
        .map((id) => catalog[id])
        .nonNulls
        .toList();
    return Card(
      key: const Key('your-journey'),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(strings.yourJourneyTitle, style: theme.textTheme.titleLarge),
            if (visited != null) ...[
              const SizedBox(height: 12),
              Text(
                strings.visitedProgress(
                  visited.count,
                  repository.destinations.length,
                ),
                key: const Key('visited-progress'),
                style: theme.textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: repository.destinations.isEmpty
                      ? 0
                      : visited.count / repository.destinations.length,
                  minHeight: 8,
                ),
              ),
            ],
            if (recent != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      strings.recentlyViewedTitle,
                      style: theme.textTheme.titleSmall,
                    ),
                  ),
                  if (recentDestinations.isNotEmpty)
                    TextButton(
                      key: const Key('clear-recently-viewed'),
                      onPressed: recent.clear,
                      child: Text(strings.recentlyViewedClear),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              if (recentDestinations.isEmpty)
                Text(
                  strings.recentlyViewedEmpty,
                  key: const Key('recently-viewed-empty'),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final destination in recentDestinations)
                      ActionChip(
                        key: ValueKey('recent-${destination.id}'),
                        avatar: Icon(destination.icon, size: 18),
                        label: Text(destination.name),
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => DestinationDetailsScreen(
                              destination: destination,
                              validatedPack: validatedPack,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
            ],
            if (notes != null) ...[
              const SizedBox(height: 16),
              OutlinedButton.icon(
                key: const Key('open-visit-notes'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => VisitNotesScreen(
                      repository: repository,
                      controller: notes,
                      validatedPack: validatedPack,
                    ),
                  ),
                ),
                icon: const Icon(Icons.edit_note_rounded),
                label: Text(strings.visitNotesOpen(notes.count)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
