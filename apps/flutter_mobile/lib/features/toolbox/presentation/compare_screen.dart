import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../discover/data/local_destination_repository.dart';
import '../../discover/domain/destination.dart';
import '../domain/trip_route.dart';
import 'tool_page.dart';

/// Two places side by side.
class CompareScreen extends StatefulWidget {
  const CompareScreen({super.key});

  @override
  State<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends State<CompareScreen> {
  final _places = LocalDestinationRepository.instance.destinations;
  late Destination _first = _places[0];
  late Destination _second = _places[1];

  /// A list of places, without the one chosen in the [other] picker, so a
  /// place cannot be compared with itself.
  Widget _picker(
    String label,
    Destination value,
    Destination other,
    ValueChanged<Destination> onChanged,
  ) => DropdownButtonFormField<Destination>(
    key: ValueKey('$label-${value.id}'),
    initialValue: value,
    isExpanded: true,
    decoration: InputDecoration(labelText: label),
    items: [
      for (final place in _places)
        if (place.id != other.id)
          DropdownMenuItem(value: place, child: Text(place.name)),
    ],
    onChanged: (place) {
      if (place != null) setState(() => onChanged(place));
    },
  );

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final distance = distanceBetween(_first.id, _second.id);
    String category(Destination place) => switch (place.category) {
      DestinationCategory.ancientCities => strings.categoryAncientCities,
      DestinationCategory.architecture => strings.categoryArchitecture,
      DestinationCategory.archaeology => strings.categoryArchaeology,
    };
    TableRow row(String label, String Function(Destination) value) => TableRow(
      children: [
        for (final cell in [
          Text(label, style: theme.textTheme.labelLarge),
          Text(value(_first)),
          Text(value(_second)),
        ])
          Padding(padding: const EdgeInsets.all(8), child: cell),
      ],
    );
    return ToolPage(
      title: strings.compareTitle,
      children: [
        _picker(
          strings.compareFirst,
          _first,
          _second,
          (place) => _first = place,
        ),
        const SizedBox(height: 12),
        _picker(
          strings.compareSecond,
          _second,
          _first,
          (place) => _second = place,
        ),
        const SizedBox(height: 20),
        Table(
          border: TableBorder(
            horizontalInside: BorderSide(
              color: theme.colorScheme.outlineVariant,
            ),
          ),
          children: [
            row('', (place) => place.name),
            row(strings.countryLabel, (place) => place.country),
            row(strings.comparePeriod, (place) => place.period),
            row(strings.categoryLabel, category),
          ],
        ),
        if (distance != null)
          ListTile(
            key: const Key('compare-distance'),
            leading: const Icon(Icons.straighten_rounded),
            title: Text(strings.compareDistance),
            subtitle: Text(
              strings.distanceKm(formatDistance(context, distance)),
            ),
          ),
      ],
    );
  }
}
