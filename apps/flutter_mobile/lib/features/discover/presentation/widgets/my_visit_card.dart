import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../my_data/my_data.dart';
import '../../../toolbox/presentation/tool_page.dart';

/// The user's star rating of a place and, once visited, the visit date.
class MyVisitCard extends StatelessWidget {
  const MyVisitCard({
    required this.destinationId,
    required this.data,
    required this.visited,
    super.key,
  });

  final String destinationId;
  final MyData data;
  final bool visited;

  /// Lets the user pick a day in the past and saves it.
  Future<void> _pickDate(BuildContext context, DateTime? current) async {
    final today = DateUtils.dateOnly(DateTime.now());
    final date = await showDatePicker(
      context: context,
      initialDate: current == null || current.isAfter(today) ? today : current,
      firstDate: DateTime(1950),
      lastDate: today,
    );
    if (date == null || !context.mounted) return;
    await reportFailedSave(context, data.setVisitDate(destinationId, date));
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([data.ratings, data.visitDates]),
    builder: (context, _) {
      final strings = AppLocalizations.of(context);
      final rating = data.ratings.value[destinationId] ?? 0;
      final date = data.visitDates.value[destinationId];
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (visited)
            TextButton.icon(
              key: const Key('visit-date'),
              onPressed: () => _pickDate(context, date),
              icon: const Icon(Icons.event_rounded),
              label: Text(
                date == null
                    ? strings.visitDateAdd
                    : strings.visitDateOn(
                        MaterialLocalizations.of(context).formatShortDate(date),
                      ),
              ),
            ),
          const SizedBox(height: 12),
          Text(
            strings.ratingTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Wrap(
            children: [
              for (var stars = 1; stars <= 5; stars++)
                IconButton(
                  key: Key('rate-$stars'),
                  tooltip: strings.ratingStars(stars),
                  isSelected: stars <= rating,
                  selectedIcon: const Icon(Icons.star_rounded),
                  icon: const Icon(Icons.star_outline_rounded),
                  onPressed: () => reportFailedSave(
                    context,
                    data.rate(destinationId, stars),
                  ),
                ),
            ],
          ),
        ],
      );
    },
  );
}
