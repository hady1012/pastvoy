import 'package:flutter/material.dart';

import '../../../core/media/network_media.dart';
import '../../../l10n/app_localizations.dart';
import '../../discover/data/local_destination_repository.dart';
import '../../my_data/my_data.dart';
import '../domain/trip_route.dart';
import 'tool_page.dart';

/// An ordered list of places to visit, with the route on Google Maps.
class TripScreen extends StatelessWidget {
  const TripScreen({required this.data, super.key});

  final MyData data;

  Future<void> _add(BuildContext context, List<String> stops) async {
    final id = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheet) => DraggableScrollableSheet(
        expand: false,
        builder: (_, controller) => ListView(
          controller: controller,
          children: [
            for (final place
                in LocalDestinationRepository.instance.destinations)
              if (!stops.contains(place.id))
                ListTile(
                  key: Key('trip-choose-${place.id}'),
                  leading: Icon(place.icon),
                  title: Text(place.name),
                  subtitle: Text(place.country),
                  onTap: () => Navigator.pop(sheet, place.id),
                ),
          ],
        ),
      ),
    );
    if (id == null || !context.mounted) return;
    await reportFailedSave(context, data.trip.save([...stops, id]));
  }

  void _move(BuildContext context, List<String> stops, int from, int to) {
    final next = [...stops];
    next.insert(to, next.removeAt(from));
    reportFailedSave(context, data.trip.save(next));
  }

  Future<void> _openMap(BuildContext context, Uri uri) async {
    final message = AppLocalizations.of(context).directionsUnavailable;
    final messenger = ScaffoldMessenger.of(context);
    if (!await ExternalLinkLauncher.open(uri)) {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: data.trip,
    builder: (context, _) {
      final strings = AppLocalizations.of(context);
      const catalog = LocalDestinationRepository.instance;
      final stops = [
        for (final id in data.trip.value)
          if (catalog.byId(id) != null) id,
      ];
      final map = tripMapUri(stops);
      return ToolPage(
        title: strings.tripTitle,
        children: [
          if (stops.isEmpty) Text(strings.tripEmpty),
          for (final (index, id) in stops.indexed)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    ListTile(
                      key: Key('trip-stop-$index-$id'),
                      leading: CircleAvatar(child: Text('${index + 1}')),
                      title: Text(catalog.byId(id)!.name),
                      subtitle: Text(catalog.byId(id)!.country),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          tooltip: strings.moveUp,
                          onPressed: index == 0
                              ? null
                              : () => _move(context, stops, index, index - 1),
                          icon: const Icon(Icons.arrow_upward_rounded),
                        ),
                        IconButton(
                          tooltip: strings.moveDown,
                          onPressed: index == stops.length - 1
                              ? null
                              : () => _move(context, stops, index, index + 1),
                          icon: const Icon(Icons.arrow_downward_rounded),
                        ),
                        IconButton(
                          tooltip: strings.removeItem,
                          onPressed: () => reportFailedSave(
                            context,
                            data.trip.save([...stops]..removeAt(index)),
                          ),
                          icon: const Icon(Icons.delete_outline_rounded),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 12),
          if (stops.length > 1) ...[
            Text(
              strings.tripTotal(formatDistance(context, routeLength(stops))),
              key: const Key('trip-total'),
            ),
            const SizedBox(height: 12),
          ],
          if (stops.length < catalog.destinations.length)
            FilledButton.icon(
              key: const Key('trip-add'),
              onPressed: () => _add(context, stops),
              icon: const Icon(Icons.add_rounded),
              label: Text(strings.tripAdd),
            ),
          if (stops.length > 2) ...[
            const SizedBox(height: 10),
            OutlinedButton.icon(
              key: const Key('trip-shorten'),
              onPressed: () => reportFailedSave(
                context,
                data.trip.save(shorterOrder(stops)),
              ),
              icon: const Icon(Icons.route_rounded),
              label: Text(strings.tripShorten),
            ),
          ],
          if (map != null) ...[
            const SizedBox(height: 10),
            OutlinedButton.icon(
              key: const Key('trip-open-map'),
              onPressed: () => _openMap(context, map),
              icon: const Icon(Icons.map_outlined),
              label: Text(strings.tripOpenMap),
            ),
          ],
        ],
      );
    },
  );
}
