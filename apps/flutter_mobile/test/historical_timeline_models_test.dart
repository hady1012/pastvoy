import 'package:flutter_mobile/features/timeline/domain/historical_timeline_models.dart';
import 'package:flutter_test/flutter_test.dart';

const _hash =
    'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
const _rights = ContentRights(
  rightsHolder: 'PastVoy synthetic fixture',
  licenseName: 'Internal demonstration license',
  attribution: 'Synthetic PastVoy demonstration content',
  offlineRedistributionAllowed: true,
  commercialUseAllowed: false,
);

PanoramaAsset _panorama(String id) => PanoramaAsset(
  id: id,
  path: 'assets/$id.jpg',
  fallbackPath: 'assets/$id-fallback.jpg',
  sha256: _hash,
  bytes: 1024,
  width: 2048,
  height: 1024,
  rights: _rights,
);

HistoricalReview _demoReview({Iterable<String> sourceIds = const []}) =>
    HistoricalReview(
      confidence: HistoricalConfidence.unreviewedDemonstration,
      status: HistoricalReviewStatus.draft,
      uncertaintyDisclosure:
          'Synthetic demonstration only; not a verified reconstruction.',
      sourceIds: sourceIds,
    );

HistoricalSite buildTimelineSite() {
  final periods = [
    HistoricalPeriod(
      id: 'modern',
      siteId: 'site',
      name: LocalizedText({'en': 'Modern'}),
      dateRange: HistoricalDateRange(
        start: HistoricalYear(2025, HistoricalEra.ce),
      ),
    ),
    HistoricalPeriod(
      id: 'ancient',
      siteId: 'site',
      name: LocalizedText({'en': 'Ancient', 'ar': 'قديم'}),
      dateRange: HistoricalDateRange(
        start: HistoricalYear(300, HistoricalEra.bce),
        end: HistoricalYear(100, HistoricalEra.bce),
        isUncertain: true,
        uncertaintyNote: 'Scholarly range pending review.',
      ),
      namedEra: 'Demonstration era',
    ),
    HistoricalPeriod(
      id: 'classical',
      siteId: 'site',
      name: LocalizedText({'en': 'Classical'}),
      dateRange: HistoricalDateRange(
        start: HistoricalYear(50, HistoricalEra.ce),
      ),
    ),
  ];
  return HistoricalSite(
    id: 'site',
    countryCode: 'JO',
    name: LocalizedText({'en': 'Synthetic Site'}),
    periods: periods,
    reconstructions: [
      for (final period in periods)
        ReconstructionExperience(
          id: 'experience-${period.id}',
          siteId: 'site',
          periodId: period.id,
          title: LocalizedText({'en': period.id}),
          panorama: _panorama(period.id),
          review: _demoReview(),
        ),
    ],
  );
}

void main() {
  test('orders BCE and CE periods chronologically', () {
    final ordered = buildTimelineSite().orderedPeriods;
    expect(ordered.map((period) => period.id), [
      'ancient',
      'classical',
      'modern',
    ]);
    expect(ordered.first.dateRange!.label, 'Circa 300 BCE–100 BCE');
    expect(ordered[1].dateRange!.label, '50 CE');
  });

  test('uncertain ranges require a visible explanation', () {
    expect(
      () => HistoricalDateRange(
        start: HistoricalYear(1, HistoricalEra.ce),
        isUncertain: true,
      ),
      throwsA(isA<TimelineModelException>()),
    );
  });

  test('rejects year zero in release-safe validation', () {
    expect(
      () => HistoricalYear(0, HistoricalEra.ce),
      throwsA(isA<TimelineModelException>()),
    );
  });

  test('rejects unsafe offline asset paths and missing rights', () {
    expect(
      () => PanoramaAsset(
        id: 'unsafe',
        path: '../outside.jpg',
        fallbackPath: 'fallback.jpg',
        sha256: _hash,
        bytes: 1,
        width: 1,
        height: 1,
        rights: _rights,
      ),
      throwsA(isA<TimelineModelException>()),
    );
    expect(
      () => PanoramaAsset(
        id: 'restricted',
        path: 'restricted.jpg',
        fallbackPath: 'fallback.jpg',
        sha256: _hash,
        bytes: 1,
        width: 1,
        height: 1,
        rights: const ContentRights(
          rightsHolder: 'Owner',
          licenseName: 'All rights reserved',
          attribution: 'Owner',
          offlineRedistributionAllowed: false,
          commercialUseAllowed: false,
        ),
      ),
      throwsA(isA<TimelineModelException>()),
    );
  });

  test('validates source references in an offline pack', () {
    final site = buildTimelineSite();
    final source = SourceReference(
      id: 'source-1',
      title: 'Synthetic fixture specification',
      citation: 'PastVoy internal demonstration fixture, 2026.',
      rights: _rights,
    );
    final validPack = OfflineContentPack(
      schemaVersion: 1,
      packId: 'timeline-demo-v1',
      version: '1.0.0',
      minimumAppVersion: '1.0.0',
      site: site,
      rights: _rights,
      sources: [source],
    );
    expect(validPack.validate, returnsNormally);

    final reviewedExperience = ReconstructionExperience(
      id: 'reviewed',
      siteId: 'reviewed-site',
      periodId: 'period',
      title: LocalizedText({'en': 'Reviewed demo'}),
      panorama: _panorama('reviewed'),
      review: _demoReview(sourceIds: ['missing-source']),
    );
    final invalidPack = OfflineContentPack(
      schemaVersion: 1,
      packId: 'invalid',
      version: '1.0.0',
      minimumAppVersion: '1.0.0',
      site: HistoricalSite(
        id: 'reviewed-site',
        countryCode: 'IL',
        name: LocalizedText({'en': 'Reviewed Site'}),
        periods: [
          HistoricalPeriod(
            id: 'period',
            siteId: 'reviewed-site',
            name: LocalizedText({'en': 'Period'}),
            namedEra: 'Named era',
          ),
        ],
        reconstructions: [reviewedExperience],
      ),
      rights: _rights,
    );
    expect(invalidPack.validate, throwsA(isA<TimelineModelException>()));
  });

  test('rejects a bundled source without offline rights', () {
    final pack = OfflineContentPack(
      schemaVersion: 1,
      packId: 'restricted-source',
      version: '1.0.0',
      minimumAppVersion: '1.0.0',
      site: buildTimelineSite(),
      rights: _rights,
      sources: [
        SourceReference(
          id: 'restricted',
          title: 'Restricted source',
          citation: 'Rights test fixture.',
          rights: const ContentRights(
            rightsHolder: 'Rights owner',
            licenseName: 'Reference only',
            attribution: 'Rights owner',
            offlineRedistributionAllowed: false,
            commercialUseAllowed: false,
          ),
        ),
      ],
    );
    expect(pack.validate, throwsA(isA<TimelineModelException>()));
  });

  test('verified evidence cannot bypass expert approval metadata', () {
    expect(
      () => HistoricalReview(
        confidence: HistoricalConfidence.verifiedEvidence,
        status: HistoricalReviewStatus.draft,
        uncertaintyDisclosure: 'Evidence limits are documented.',
      ),
      throwsA(isA<TimelineModelException>()),
    );
  });
}
