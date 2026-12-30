import '../../time_travel/data/time_travel_repository.dart';

/// One sentence of a place's history.
class PlaceFact {
  const PlaceFact({
    required this.destinationId,
    required this.period,
    required this.text,
  });

  final String destinationId;
  final String period;
  final String text;
}

/// All facts, with the places taking turns so neighbours differ.
///
/// The last line about "today" ends with an instruction for the film ("look
/// around and switch periods"), which makes no sense elsewhere, so it is
/// left out.
List<PlaceFact> placeFacts(List<TimeTravelPlace> places, String language) {
  final perPlace = [
    for (final place in places)
      [
        for (final period in place.periods)
          for (final (index, line) in period.lines(language).indexed)
            if (period.id != 'today' || index == 0)
              PlaceFact(
                destinationId: place.destinationId,
                period: period.label(language),
                text: line,
              ),
      ],
  ];
  final facts = <PlaceFact>[];
  for (var i = 0; perPlace.any((list) => i < list.length); i++) {
    for (final list in perPlace) {
      if (i < list.length) facts.add(list[i]);
    }
  }
  return facts;
}

/// The same fact all day, and the next one tomorrow.
PlaceFact? factForDay(List<PlaceFact> facts, DateTime day) {
  if (facts.isEmpty) return null;
  final days = DateTime.utc(
    day.year,
    day.month,
    day.day,
  ).difference(DateTime.utc(2026)).inDays;
  return facts[days % facts.length];
}

/// Facts that contain every word of [query], in any order.
List<PlaceFact> searchFacts(
  List<PlaceFact> facts,
  String query,
  String Function(String destinationId) nameOf,
) {
  final words = query.toLowerCase().split(RegExp(r'\s+'))
    ..removeWhere((word) => word.isEmpty);
  if (words.isEmpty) return const [];
  return [
    for (final fact in facts)
      if ('${nameOf(fact.destinationId)} ${fact.period} ${fact.text}'
              .toLowerCase()
          case final text when words.every(text.contains))
        fact,
  ];
}

/// The year each past period starts, for ordering only. Negative is BCE; a
/// period known by its century uses the century's first year.
const _startYears = {
  'caesarea-demo': {'herodian': -22, 'crusader': 1201},
  'petra-demo': {'nabataean': 1, 'byzantine': 501},
  'colosseum-demo': {'inauguration': 80, 'middle-ages': 1301},
  'jerusalem-demo': {'second-temple': 1, 'ottoman': 1501},
  'giza-pyramids': {'old-kingdom': -2560, 'middle-ages': 1301},
  'jerash-ruins': {'roman': 101, 'byzantine': 501},
  'acropolis-athens': {'classical': -500, 'ottoman': 1601},
  'pompeii-ruins': {'roman': 79, 'rediscovery': 1701},
  'stonehenge': {'neolithic': -2500, 'bronze-age': -1500},
  'machu-picchu': {'inca': 1401, 'hidden': 1601},
  'angkor-wat': {'khmer': 1101, 'buddhist': 1501},
  'great-wall': {'qin': -300, 'ming': 1501},
};

int? startYear(String destinationId, String periodId) =>
    _startYears[destinationId]?[periodId];

/// The start of the oldest period shown for a place.
int? oldestYear(String destinationId) {
  final years = _startYears[destinationId]?.values;
  return years?.reduce((a, b) => a < b ? a : b);
}
