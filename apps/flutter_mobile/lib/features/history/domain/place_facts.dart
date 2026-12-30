import 'dart:math';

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

/// Collects the facts of all [places] in one list.
///
/// The last line about "today" ends with an instruction for the film ("look
/// around and switch periods"), which makes no sense elsewhere, so only the
/// first line of that period is used.
List<PlaceFact> placeFacts(List<TimeTravelPlace> places, String language) {
  final facts = <PlaceFact>[];
  for (final place in places) {
    for (final period in place.periods) {
      final lines = period.lines(language);
      for (final line in period.id == 'today' ? lines.take(1) : lines) {
        facts.add(
          PlaceFact(
            destinationId: place.destinationId,
            period: period.label(language),
            text: line,
          ),
        );
      }
    }
  }
  return facts;
}

/// The same fact all day, and the next one tomorrow.
PlaceFact? factForDay(List<PlaceFact> facts, DateTime day) {
  if (facts.isEmpty) return null;
  // The same seed gives the same order every time, so the list is mixed but
  // the fact does not change when the app is opened again.
  final mixed = [...facts]..shuffle(Random(1));
  // UTC days always have 24 hours; local days can have 23 or 25.
  final date = DateTime.utc(day.year, day.month, day.day);
  final dayNumber = date.difference(DateTime.utc(2026)).inDays;
  // The remainder starts again at the first fact after the last one.
  return mixed[dayNumber % mixed.length];
}

/// Facts that contain every word of [query], in any order.
///
/// [nameOf] gives the name of a place, so that a search for "petra" finds the
/// facts of Petra even when they do not mention the name.
List<PlaceFact> searchFacts(
  List<PlaceFact> facts,
  String query,
  String Function(String destinationId) nameOf,
) {
  final words = query.toLowerCase().trim().split(RegExp(r'\s+'));
  // Splitting an empty text gives one empty word, which matches everything.
  if (words.first.isEmpty) return const [];
  return facts.where((fact) {
    final text = '${nameOf(fact.destinationId)} ${fact.period} ${fact.text}'
        .toLowerCase();
    return words.every(text.contains);
  }).toList();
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
