import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../discover/data/local_destination_repository.dart';
import '../../toolbox/presentation/tool_page.dart';
import '../domain/place_facts.dart';
import 'history_loader.dart';

/// One history fact per day; tapping it opens the place.
class DailyFactCard extends StatelessWidget {
  const DailyFactCard({this.loadPlaces, this.today, super.key});

  final LoadPlaces? loadPlaces;
  final DateTime? today;

  @override
  Widget build(BuildContext context) => HistoryLoader(
    quiet: true,
    loadPlaces: loadPlaces,
    builder: (context, places) {
      final language = Localizations.localeOf(context).languageCode;
      final fact = factForDay(
        placeFacts(places, language),
        today ?? DateTime.now(),
      );
      final place = fact == null
          ? null
          : LocalDestinationRepository.instance.byId(fact.destinationId);
      if (fact == null || place == null) return const SizedBox.shrink();
      final theme = Theme.of(context);
      return Card(
        key: const Key('daily-fact'),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => openDestination(context, place),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppLocalizations.of(context).dailyFactTitle,
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                Text(fact.text, style: theme.textTheme.bodyLarge),
                const SizedBox(height: 10),
                Text(
                  '${place.name} · ${fact.period}',
                  style: theme.textTheme.labelLarge,
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
