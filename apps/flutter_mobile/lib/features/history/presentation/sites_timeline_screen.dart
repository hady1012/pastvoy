import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../discover/data/local_destination_repository.dart';
import '../../toolbox/presentation/tool_page.dart';
import '../domain/place_facts.dart';
import 'history_loader.dart';

/// The past periods of all places in one list, oldest first.
class SitesTimelineScreen extends StatelessWidget {
  const SitesTimelineScreen({this.loadPlaces, super.key});

  final LoadPlaces? loadPlaces;

  @override
  Widget build(BuildContext context) => ToolPage(
    title: AppLocalizations.of(context).sitesTimelineTitle,
    children: [
      HistoryLoader(
        loadPlaces: loadPlaces,
        builder: (context, places) {
          final language = Localizations.localeOf(context).languageCode;
          final events = [
            for (final place in places)
              for (final period in place.periods)
                if (startYear(place.destinationId, period.id) case final year?)
                  (year: year, id: place.destinationId, period: period),
          ]..sort((a, b) => a.year.compareTo(b.year));
          return Column(
            children: [
              for (final event in events)
                if (LocalDestinationRepository.instance.byId(event.id)
                    case final place?)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      key: Key('timeline-${event.id}-${event.period.id}'),
                      leading: Icon(place.icon, color: place.accent),
                      title: Text(place.name),
                      subtitle: Text(event.period.label(language)),
                      onTap: () => openDestination(context, place),
                    ),
                  ),
            ],
          );
        },
      ),
    ],
  );
}
