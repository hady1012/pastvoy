import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../discover/data/local_destination_repository.dart';
import '../../../experience/data/bundled_content_pack_repository.dart';
import '../../../visit_notes/presentation/visit_notes_controller.dart';
import '../../../visit_notes/presentation/visit_notes_widgets.dart';

/// Home section with the user's personal history: visit notes entry point.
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
    if (notes == null) return const SizedBox.shrink();
    final strings = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      key: const Key('your-journey'),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(strings.yourJourneyTitle, style: theme.textTheme.titleLarge),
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
        ),
      ),
    );
  }
}
