import '../../time_travel/data/time_travel_repository.dart';

/// One fact about a place, with the period it belongs to.
class GuideFact {
  const GuideFact({required this.period, required this.text});

  final String period;
  final String text;
}

/// Answers questions about one place from the history saved in the app.
///
/// This is a word search, not an AI model. It only returns sentences that are
/// already in the app, so it can never invent history.
class PlaceGuide {
  /// Turns the place's periods into one flat list of facts.
  PlaceGuide(TimeTravelPlace place, String languageCode)
    : facts = [
        for (final period in place.periods)
          for (final line in period.lines(languageCode))
            GuideFact(period: period.label(languageCode), text: line),
      ];

  static const maxQuestionLength = 240;
  static const _maxAnswers = 2;

  /// Question words appear in many sentences but do not say what the question
  /// is about, so they are not searched for.
  static const _questionWords = {
    'what', 'when', 'where', 'there', 'which', 'about', 'this', 'that', //
    'with', 'from', 'have', 'does', 'were',
  };

  final List<GuideFact> facts;

  /// The names of the periods, without repeats (a Set keeps each name once).
  List<String> get periods => {for (final fact in facts) fact.period}.toList();

  /// All facts of one period.
  List<GuideFact> about(String period) =>
      facts.where((fact) => fact.period == period).toList();

  /// The facts that contain the most words of [question].
  ///
  /// Returns an empty list when no word is found, and the screen then says
  /// that it has no answer.
  List<GuideFact> ask(String question) {
    final words = _searchWords(question);
    final matches = facts.where((fact) => _score(fact, words) > 0).toList();
    // Highest score first.
    matches.sort((a, b) => _score(b, words).compareTo(_score(a, words)));
    return matches.take(_maxAnswers).toList();
  }

  /// How many of [words] appear in the fact.
  int _score(GuideFact fact, List<String> words) {
    final text = '${fact.period} ${fact.text}'.toLowerCase();
    return words.where(text.contains).length;
  }

  /// Splits the question into words. Words of up to three letters ("the",
  /// "was") are skipped because they match almost every fact.
  List<String> _searchWords(String question) => question
      .toLowerCase()
      .split(RegExp(r'[\s?!.,]+'))
      .where((word) => word.length > 3 && !_questionWords.contains(word))
      .toList();
}
