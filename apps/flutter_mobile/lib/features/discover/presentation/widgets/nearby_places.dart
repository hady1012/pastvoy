import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../toolbox/domain/trip_route.dart';
import '../../../toolbox/presentation/tool_page.dart';
import '../../data/local_destination_repository.dart';

/// The closest other places, measured in a straight line.
class NearbyPlaces extends StatelessWidget {
  const NearbyPlaces({required this.destinationId, super.key});

  final String destinationId;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    String distanceText(double kilometres) =>
        strings.distanceKm(formatDistance(context, kilometres));
    return Column(
      key: const Key('nearby-places'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.nearbyTitle,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (id, distance) in nearestPlaces(destinationId))
              if (LocalDestinationRepository.instance.byId(id)
                  case final place?)
                ActionChip(
                  key: Key('nearby-$id'),
                  avatar: Icon(place.icon, size: 18),
                  label: Text('${place.name} · ${distanceText(distance)}'),
                  onPressed: () => openDestination(context, place),
                ),
          ],
        ),
      ],
    );
  }
}
