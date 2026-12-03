import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../experience/data/bundled_content_pack_repository.dart';
import '../data/local_destination_repository.dart';
import 'destination_details_screen.dart';
import 'saved_destinations_controller.dart';

class SavedDestinationsScreen extends StatelessWidget {
  const SavedDestinationsScreen({
    required this.repository,
    required this.controller,
    this.validatedPack,
    super.key,
  });

  final LocalDestinationRepository repository;
  final SavedDestinationsController controller;
  final ValidatedContentPack? validatedPack;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final catalog = {for (final item in repository.destinations) item.id: item};
    return Scaffold(
      appBar: AppBar(title: Text(strings.savedDestinations)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListenableBuilder(
              listenable: controller,
              builder: (context, _) {
                final destinations = controller.ids
                    .map((id) => catalog[id])
                    .nonNulls;
                return ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    if (controller.status == SavedDestinationsStatus.loading)
                      const Center(child: CircularProgressIndicator())
                    else if (controller.status ==
                        SavedDestinationsStatus.unavailable) ...[
                      Text(strings.savedDestinationsUnavailable),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton(
                          onPressed: controller.load,
                          child: Text(strings.retryValidation),
                        ),
                      ),
                    ] else if (destinations.isEmpty)
                      Text(strings.savedDestinationsEmpty)
                    else ...[
                      Text(strings.savedDestinationsOffline),
                      for (final destination in destinations)
                        ListTile(
                          key: ValueKey('saved-${destination.id}'),
                          leading: const Icon(Icons.place_outlined),
                          title: Text(destination.name),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => DestinationDetailsScreen(
                                destination: destination,
                                validatedPack: validatedPack,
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
