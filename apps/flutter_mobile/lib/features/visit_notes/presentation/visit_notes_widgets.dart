import 'package:flutter/material.dart';

import '../../../core/media/share_text.dart';
import '../../../l10n/app_localizations.dart';
import '../../discover/data/local_destination_repository.dart';
import '../../discover/domain/destination.dart';
import '../../discover/presentation/destination_details_screen.dart';
import '../../experience/data/bundled_content_pack_repository.dart';
import 'visit_notes_controller.dart';

/// Card on the destination details screen showing and editing the note.
class VisitNoteCard extends StatelessWidget {
  const VisitNoteCard({
    required this.destination,
    required this.controller,
    super.key,
  });

  final Destination destination;
  final VisitNotesController controller;

  Future<void> _edit(BuildContext context) async {
    final strings = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final existing = controller.noteFor(destination.id);
    final result = await showDialog<_EditResult>(
      context: context,
      builder: (_) => _EditNoteDialog(initial: existing ?? ''),
    );
    if (result == null) return;
    final ok = await controller.save(
      destination.id,
      result.delete ? '' : result.text,
    );
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            !ok
                ? strings.visitNotesSaveFailed
                : controller.noteFor(destination.id) == null
                ? strings.visitNotesDeleted
                : strings.visitNotesSaved,
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final note = controller.noteFor(destination.id);
    return Card(
      key: const Key('visit-note-card'),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.edit_note_rounded),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    strings.visitNotesTitle,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              note ?? strings.visitNotesEmptyForPlace,
              key: const Key('visit-note-text'),
              style: note == null
                  ? theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    )
                  : theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 8),
            Text(strings.visitNotesPrivacy, style: theme.textTheme.bodySmall),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                key: const Key('visit-note-edit'),
                onPressed: () => _edit(context),
                icon: Icon(note == null ? Icons.add : Icons.edit_outlined),
                label: Text(
                  note == null ? strings.visitNotesAdd : strings.visitNotesEdit,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EditResult {
  const _EditResult(this.text, {this.delete = false});

  final String text;
  final bool delete;
}

class _EditNoteDialog extends StatefulWidget {
  const _EditNoteDialog({required this.initial});

  final String initial;

  @override
  State<_EditNoteDialog> createState() => _EditNoteDialogState();
}

class _EditNoteDialogState extends State<_EditNoteDialog> {
  late final _text = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final material = MaterialLocalizations.of(context);
    return AlertDialog(
      title: Text(strings.visitNotesTitle),
      content: TextField(
        key: const Key('visit-note-field'),
        controller: _text,
        autofocus: true,
        maxLines: 5,
        minLines: 3,
        maxLength: VisitNotesController.maxLength,
        decoration: InputDecoration(
          hintText: strings.visitNotesHint,
          border: const OutlineInputBorder(),
        ),
      ),
      actions: [
        if (widget.initial.isNotEmpty)
          TextButton(
            key: const Key('visit-note-delete'),
            onPressed: () =>
                Navigator.pop(context, const _EditResult('', delete: true)),
            child: Text(strings.visitNotesDelete),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(material.cancelButtonLabel),
        ),
        FilledButton(
          key: const Key('visit-note-save'),
          onPressed: () => Navigator.pop(context, _EditResult(_text.text)),
          child: Text(strings.visitNotesSave),
        ),
      ],
    );
  }
}

/// List of every destination that has a note, with search.
class VisitNotesScreen extends StatefulWidget {
  const VisitNotesScreen({
    required this.repository,
    required this.controller,
    this.validatedPack,
    super.key,
  });

  final LocalDestinationRepository repository;
  final VisitNotesController controller;
  final ValidatedContentPack? validatedPack;

  @override
  State<VisitNotesScreen> createState() => _VisitNotesScreenState();
}

class _VisitNotesScreenState extends State<VisitNotesScreen> {
  String _query = '';

  /// A note matches when its text or its place's name contains the query.
  bool _matches(Destination destination) {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return true;
    final note = widget.controller.noteFor(destination.id) ?? '';
    return destination.name.toLowerCase().contains(query) ||
        note.toLowerCase().contains(query);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final repository = widget.repository;
    final controller = widget.controller;
    final validatedPack = widget.validatedPack;
    final catalog = {for (final item in repository.destinations) item.id: item};
    return Scaffold(
      appBar: AppBar(
        title: Text(strings.visitNotesTitle),
        actions: [
          ListenableBuilder(
            listenable: controller,
            builder: (context, _) => IconButton(
              key: const Key('export-visit-notes'),
              tooltip: strings.notesExport,
              onPressed: controller.count == 0
                  ? null
                  : () => shareText(
                      context,
                      [
                        for (final id in controller.destinationIds)
                          if (catalog[id] case final place?)
                            '${place.name}\n${controller.noteFor(id)}',
                      ].join('\n\n'),
                    ),
              icon: const Icon(Icons.ios_share_rounded),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListenableBuilder(
              listenable: controller,
              builder: (context, _) {
                final entries = controller.destinationIds
                    .map((id) => catalog[id])
                    .nonNulls
                    .toList();
                return ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    Text(strings.visitNotesPrivacy),
                    const SizedBox(height: 12),
                    if (entries.isEmpty)
                      Text(
                        strings.visitNotesListEmpty,
                        key: const Key('visit-notes-empty'),
                      )
                    else ...[
                      TextField(
                        key: const Key('visit-notes-search'),
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search_rounded),
                          hintText: strings.visitNotesSearchHint,
                        ),
                        onChanged: (value) => setState(() => _query = value),
                      ),
                      const SizedBox(height: 12),
                      if (!entries.any(_matches))
                        Text(
                          strings.visitNotesNoMatches,
                          key: const Key('visit-notes-no-matches'),
                        ),
                      for (final destination in entries.where(_matches))
                        Card(
                          child: ListTile(
                            key: ValueKey('note-${destination.id}'),
                            leading: Icon(destination.icon),
                            title: Text(destination.name),
                            subtitle: Text(
                              controller.noteFor(destination.id) ?? '',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => DestinationDetailsScreen(
                                  destination: destination,
                                  validatedPack: validatedPack,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
