import '../../time_travel/data/time_travel_repository.dart';

/// One fact about a place, with the period it belongs to.
class GuideFact {
  const GuideFact({required this.period, required this.text});

  final String period;
  final String text;
}

/// Answers questions about one place from its own bundled history.
///
/// This is a keyword search, not an AI model: it only ever returns sentences
/// that are already in the app, so it cannot invent history.
class PlaceGuide {
  PlaceGuide(TimeTravelPlace place, String languageCode)
    : facts = [
        for (final period in place.periods)
          for (final line in period.lines(languageCode))
            GuideFact(period: period.label(languageCode), text: line),
      ];

  static const maxQuestionLength = 240;
  static const _maxAnswers = 2;

  final List<GuideFact> facts;

  /// The place's periods, offered as suggested questions.
  List<String> get periods => {for (final fact in facts) fact.period}.toList();

  List<GuideFact> about(String period) => [
    for (final fact in facts)
      if (fact.period == period) fact,
  ];

  /// The best matching facts, or an empty list when nothing matches.
  ///
  /// A word found in few facts says more than one found in many, so each
  /// match adds `1 / number of facts containing the word`. Words found in
  /// more than half of the facts are ignored.
  List<GuideFact> ask(String question) {
    final factWords = [
      for (final fact in facts) _words('${fact.period} ${fact.text}'),
    ];
    final scores = List<double>.filled(facts.length, 0);
    for (final word in _words(question).difference(_commonWords)) {
      final matches = [
        for (var i = 0; i < factWords.length; i++)
          if (factWords[i].any((other) => _sameWord(word, other))) i,
      ];
      if (matches.isEmpty || matches.length > facts.length / 2) continue;
      for (final i in matches) {
        scores[i] += 1 / matches.length;
      }
    }
    final ranked =
        [
          for (var i = 0; i < facts.length; i++)
            if (scores[i] > 0) i,
        ]..sort((a, b) {
          final byScore = scores[b].compareTo(scores[a]);
          return byScore != 0 ? byScore : a.compareTo(b);
        });
    return [for (final i in ranked.take(_maxAnswers)) facts[i]];
  }

  /// Lower-case words of three or more letters or digits, in any alphabet.
  static Set<String> _words(String text) => {
    for (final match in RegExp(
      r'[\p{L}\p{M}\p{N}]{3,}',
      unicode: true,
    ).allMatches(text.toLowerCase()))
      match.group(0)!,
  };

  /// Treats "earthquake" and "earthquakes" as the same word. In Hebrew and
  /// Arabic short words are attached to the front, so endings match too.
  static bool _sameWord(String a, String b) {
    if (a == b) return true;
    final short = a.length < b.length ? a : b;
    final long = a.length < b.length ? b : a;
    if (short.length < 4 || long.length - short.length > 3) return false;
    if (long.startsWith(short)) return true;
    return _rightToLeft.hasMatch(short) && long.endsWith(short);
  }

  static final _rightToLeft = RegExp(r'[\u0590-\u06FF]');

  /// Question words and other words that say nothing about the topic.
  static const _commonWords = {
    'the', 'and', 'was', 'were', 'did', 'does', 'what', 'when', 'where', //
    'who', 'why', 'how', 'which', 'about', 'for', 'with', 'this', 'that',
    'here', 'there', 'tell', 'has', 'have', 'had', 'are', 'its', 'from',
    'מתי', 'איפה', 'למה', 'איך', 'היה', 'היו', 'הוא', 'היא', 'متى', 'أين',
    'لماذا', 'كيف', 'كان', 'كانت', 'هذا', 'هذه', 'ماذا', 'quand',
    'pourquoi', 'comment', 'qui', 'que', 'est', 'les', 'des', 'une',
    'dans', 'pour', 'cuándo', 'dónde', 'por', 'qué', 'cómo', 'quién',
    'fue', 'los', 'las', 'una', 'del', 'para', 'con', 'wann', 'warum',
    'wie', 'wer', 'der', 'die', 'das', 'und', 'ist', 'war', 'den', 'dem',
    'ein', 'eine', 'quando', 'dove', 'perché', 'come', 'chi', 'cosa',
    'che', 'gli', 'della', 'onde', 'quem', 'como', 'foi', 'uma', 'dos',
  };
}
