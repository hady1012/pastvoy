import '../domain/historical_guide.dart';

class OfflineHistoricalGuideRepository implements HistoricalGuideRepository {
  const OfflineHistoricalGuideRepository({
    this.responseDelay = const Duration(milliseconds: 250),
    HistoricalKnowledgeRepository? knowledgeRepository,
    HistoricalSourceRetriever? retriever,
    GuideResponseValidator? validator,
  }) : _knowledgeRepository =
           knowledgeRepository ?? const SyntheticGuideKnowledgeRepository(),
       _retriever = retriever ?? const KeywordHistoricalSourceRetriever(),
       _validator = validator ?? const AllowlistedGuideResponseValidator();

  static const maxQuestionLength = 240;

  final Duration responseDelay;
  final HistoricalKnowledgeRepository _knowledgeRepository;
  final HistoricalSourceRetriever _retriever;
  final GuideResponseValidator _validator;

  @override
  List<String> get suggestedQuestions => const [
    'Which details are historically verified?',
    'What changes between the two periods?',
    'Which elements are artistic interpretations?',
    'What architectural elements are visible?',
  ];

  @override
  Future<HistoricalGuideAnswer> ask(HistoricalGuideRequest request) async {
    final question = _normalizeAndValidate(request.question);
    if (responseDelay > Duration.zero) {
      await Future<void>.delayed(responseDelay);
    }
    final entries = _knowledgeRepository.entriesFor(
      siteId: request.siteId,
      periodId: request.periodId,
    );
    final match = _retriever.retrieve(question, entries);
    final answer = match?.answer ?? _unsupportedAnswer;
    final allowedIds = entries
        .expand((entry) => entry.answer.sources)
        .map((source) => source.id)
        .toSet();
    return _validator.validate(answer, allowedIds);
  }

  static String _normalizeAndValidate(String value) {
    final normalized = value.trim().replaceAll(RegExp(r'\s+'), ' ');
    if (normalized.isEmpty) {
      throw const HistoricalGuideInputException(
        HistoricalGuideInputError.empty,
      );
    }
    if (normalized.length > maxQuestionLength) {
      throw const HistoricalGuideInputException(
        HistoricalGuideInputError.tooLong,
        maxLength: maxQuestionLength,
      );
    }
    if (RegExp(r'[\u0000-\u0008\u000B\u000C\u000E-\u001F]')
        .hasMatch(normalized)) {
      throw const HistoricalGuideInputException(
        HistoricalGuideInputError.unsupportedCharacters,
      );
    }
    return normalized.toLowerCase();
  }

  static const _unsupportedAnswer = HistoricalGuideAnswer(
    text: 'This offline demonstration does not have a reviewed answer for that question. Try one of the suggested questions. No live model or web search was used.',
    uncertaintyNotice: 'Unsupported questions are not guessed. Historical answers require reviewed evidence that is not included in this synthetic fixture.',
    sources: [],
    isSupported: false,
  );
}

class SyntheticGuideKnowledgeRepository
    implements HistoricalKnowledgeRepository {
  const SyntheticGuideKnowledgeRepository();

  static const _manifest = GuideSourceReference(
    id: 'synthetic-pack-manifest',
    title: 'Bundled synthetic content manifest',
    locator: 'synthetic-panorama-v1/manifest.json',
    kind: GuideSourceKind.fixtureManifest,
    isHistoricalEvidence: false,
  );
  static const _timeline = GuideSourceReference(
    id: 'synthetic-timeline-manifest',
    title: 'Bundled fictional timeline manifest',
    locator: 'synthetic-panorama-v1/timeline-manifest.json',
    kind: GuideSourceKind.timelineManifest,
    isHistoricalEvidence: false,
  );

  static const _entries = [
    HistoricalKnowledgeEntry(
      id: 'verified-details',
      suggestedQuestion: 'Which details are historically verified?',
      keywords: {'verified', 'evidence', 'historically', 'source'},
      answer: HistoricalGuideAnswer(
        text: 'No visual detail in this engineering fixture is verified as historical. The app verifies file integrity, provenance metadata, and explicit synthetic labels—not the historical accuracy of the scene.',
        uncertaintyNotice: 'Asset verification must not be confused with historical verification.',
        sources: [_manifest, _timeline],
      ),
    ),
    HistoricalKnowledgeEntry(
      id: 'period-change',
      suggestedQuestion: 'What changes between the two periods?',
      keywords: {'change', 'changes', 'between', 'period', 'timeline'},
      answer: HistoricalGuideAnswer(
        text: 'The two fictional periods switch between different synthetic panorama artwork and disclosure metadata while preserving camera direction and zoom. This demonstrates timeline mechanics, not change at a real historical site.',
        uncertaintyNotice: 'The fictional dates and visual differences have no archaeological meaning.',
        sources: [_timeline, _manifest],
      ),
    ),
    HistoricalKnowledgeEntry(
      id: 'artistic-elements',
      suggestedQuestion: 'Which elements are artistic interpretations?',
      keywords: {'artistic', 'interpretation', 'generated', 'synthetic'},
      answer: HistoricalGuideAnswer(
        text: 'All panorama geometry, colors, lighting, and scene details are synthetic demonstration material. The dusk variant is explicitly recorded as an AI-generated abstract engineering fixture.',
        uncertaintyNotice: 'These visuals are not evidence and must not be interpreted as a reconstruction of a real place.',
        sources: [_manifest, _timeline],
      ),
    ),
    HistoricalKnowledgeEntry(
      id: 'visible-elements',
      suggestedQuestion: 'What architectural elements are visible?',
      keywords: {'architectural', 'architecture', 'visible', 'elements'},
      answer: HistoricalGuideAnswer(
        text: 'The panorama contains abstract grid-like forms for testing interaction. They are not documented buildings or architectural features, so this guide cannot identify them historically.',
        uncertaintyNotice: 'A source-reviewed reconstruction pack would be required before naming architectural elements.',
        sources: [_manifest],
      ),
    ),
  ];

  @override
  List<HistoricalKnowledgeEntry> entriesFor({
    required String siteId,
    required String? periodId,
  }) => _entries;
}

class KeywordHistoricalSourceRetriever implements HistoricalSourceRetriever {
  const KeywordHistoricalSourceRetriever();

  @override
  HistoricalKnowledgeEntry? retrieve(
    String normalizedQuestion,
    List<HistoricalKnowledgeEntry> entries,
  ) {
    HistoricalKnowledgeEntry? best;
    var bestScore = 0;
    final tokens = normalizedQuestion
        .split(RegExp(r'[^a-z0-9]+'))
        .where((token) => token.length > 2)
        .toSet();
    for (final entry in entries) {
      final score = entry.keywords.intersection(tokens).length;
      if (score > bestScore) {
        best = entry;
        bestScore = score;
      }
    }
    return best;
  }
}

class AllowlistedGuideResponseValidator implements GuideResponseValidator {
  const AllowlistedGuideResponseValidator();

  @override
  HistoricalGuideAnswer validate(
    HistoricalGuideAnswer answer,
    Set<String> allowedSourceIds,
  ) {
    if (answer.text.trim().isEmpty || answer.uncertaintyNotice.trim().isEmpty) {
      throw StateError('Guide response is incomplete.');
    }
    if (answer.sources.any((source) => !allowedSourceIds.contains(source.id))) {
      throw StateError('Guide response contains an unapproved source.');
    }
    return answer;
  }
}

class AllowlistedGuideSourceAttribution implements GuideSourceAttribution {
  const AllowlistedGuideSourceAttribution();

  @override
  List<GuideSourceReference> resolve(
    Iterable<String> sourceIds,
    Iterable<GuideSourceReference> allowedSources,
  ) {
    final ids = sourceIds.toSet();
    return allowedSources
        .where((source) => ids.contains(source.id))
        .toList(growable: false);
  }
}
