import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../time_travel/data/time_travel_repository.dart';
import '../../domain/destination.dart';
import 'destination_artwork.dart';

class DestinationCard extends StatelessWidget {
  const DestinationCard({
    required this.destination,
    required this.onTap,
    super.key,
  });

  final Destination destination;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                DestinationArtwork(destination: destination, height: 196),
                PositionedDirectional(
                  top: 12,
                  start: 12,
                  end: 12,
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      PhotoPill(
                        icon: Icons.public_rounded,
                        label: destination.country,
                      ),
                      if (TimeTravelRepository.supports(destination.id))
                        PhotoPill(
                          icon: Icons.history_toggle_off_rounded,
                          label: localizations.timeTravelBadge,
                        )
                      else if (destination.video360 != null)
                        PhotoPill(
                          icon: Icons.threesixty_rounded,
                          label: localizations.video360Badge,
                        ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 18, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(destination.name, style: theme.textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.place_outlined,
                        size: 18,
                        color: theme.colorScheme.secondary,
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          destination.location,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    destination.summary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: FilledButton.tonalIcon(
                      onPressed: onTap,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(48, 44),
                      ),
                      iconAlignment: IconAlignment.end,
                      icon: const Icon(Icons.arrow_forward_rounded),
                      label: Text(localizations.explore),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DemoContentBadge extends StatelessWidget {
  const DemoContentBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Semantics(
      label: localizations.demoContentSemantics,
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.tertiaryContainer,
          borderRadius: BorderRadius.circular(99),
        ),
        child: Text(
          localizations.demoContentBadge,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}
