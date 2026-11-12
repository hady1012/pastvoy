enum GuideSourceKind { fixtureManifest, timelineManifest, reviewDisclosure }

class GuideSourceReference {
  const GuideSourceReference({
    required this.id,
    required this.title,
    required this.locator,
    required this.kind,
    required this.isHistoricalEvidence,
  });

  final String id;
  final String title;
  final String locator;
  final GuideSourceKind kind;
  final bool isHistoricalEvidence;
}

class HistoricalGuideRequest {
  const HistoricalGuideRequest({
    required this.question,
    required this.siteId,
    required this.periodId,
    required this.locale,
  });

  final String question;
  final String siteId;
  final String? periodId;
  final String locale;
}

class HistoricalGuideAnswer {
  const HistoricalGuideAnswer({
    required this.text,
    required this.uncertaintyNotice,
    required this.sources,
    this.isSupported = true,
  });

  final String text;
  final String uncertaintyNotice;
  final List<GuideSourceReference> sources;
  final bool isSupported;

  bool get isLiveAiInference => false;
}

class HistoricalKnowledgeEntry {
  const HistoricalKnowledgeEntry({
    required this.id,
    required this.suggestedQuestion,
    required this.keywords,
    required this.answer,
  });

  final String id;
  final String suggestedQuestion;
  final Set<String> keywords;
  final HistoricalGuideAnswer answer;
}

abstract interface class HistoricalGuideRepository {
  List<String> get suggestedQuestions;

  Future<HistoricalGuideAnswer> ask(HistoricalGuideRequest request);
}

abstract interface class HistoricalKnowledgeRepository {
  List<HistoricalKnowledgeEntry> entriesFor({
    required String siteId,
    required String? periodId,
  });
}

abstract interface class HistoricalSourceRetriever {
  HistoricalKnowledgeEntry? retrieve(
    String normalizedQuestion,
    List<HistoricalKnowledgeEntry> entries,
  );
}

/// Future server-side boundary. Provider credentials must never implement this
/// interface inside the Flutter client.
abstract interface class HistoricalAiServiceAdapter {
  Future<HistoricalGuideAnswer> generate({
    required HistoricalGuideRequest request,
    required List<HistoricalKnowledgeEntry> retrievedContext,
  });
}

abstract interface class GuideResponseValidator {
  HistoricalGuideAnswer validate(
    HistoricalGuideAnswer answer,
    Set<String> allowedSourceIds,
  );
}

abstract interface class GuideSourceAttribution {
  List<GuideSourceReference> resolve(
    Iterable<String> sourceIds,
    Iterable<GuideSourceReference> allowedSources,
  );
}

enum HistoricalGuideInputError { empty, tooLong, unsupportedCharacters }

class HistoricalGuideInputException implements Exception {
  const HistoricalGuideInputException(this.code, {this.maxLength});

  final HistoricalGuideInputError code;
  final int? maxLength;

  @override
  String toString() => 'HistoricalGuideInputException: $code';
}
