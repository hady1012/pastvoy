import '../../experience/domain/content_manifest.dart';
import '../domain/historical_timeline_models.dart';

class BundledTimelineFixture {
  BundledTimelineFixture({
    required this.contentPack,
    required Map<String, String> narrationAssetIds,
    required Map<String, String> captionAssetIds,
  }) : narrationAssetIds = Map.unmodifiable(narrationAssetIds),
       captionAssetIds = Map.unmodifiable(captionAssetIds);

  factory BundledTimelineFixture.fromJson({
    required Map<String, Object?> json,
    required ContentManifest assetManifest,
    required String assetRoot,
  }) {
    if (json['schemaVersion'] != 1) {
      throw const ContentManifestException(
        'Unsupported timeline schema version.',
      );
    }
    final siteJson = _object(json['site'], 'Timeline site is missing.');
    final siteId = _string(siteJson['id'], 'Timeline site ID is missing.');
    final periodsJson = _list(json['periods'], 'Timeline periods are missing.');
    final rights = _rights(
      _object(json['rights'], 'Timeline rights are missing.'),
    );
    final periods = <HistoricalPeriod>[];
    final experiences = <ReconstructionExperience>[];
    final narrationIds = <String, String>{};
    final captionIds = <String, String>{};

    for (final rawPeriod in periodsJson) {
      final periodJson = _object(rawPeriod, 'Timeline period is invalid.');
      final periodId = _string(
        periodJson['id'],
        'Timeline period ID is missing.',
      );
      final dateJson = _object(
        periodJson['dateRange'],
        'Timeline date range is missing.',
      );
      final dateRange = HistoricalDateRange(
        start: _year(_object(dateJson['start'], 'Start year is missing.')),
        end: _year(_object(dateJson['end'], 'End year is missing.')),
        isUncertain: dateJson['isUncertain'] == true,
        uncertaintyNote: dateJson['uncertaintyNote'] as String?,
      );
      final period = HistoricalPeriod(
        id: periodId,
        siteId: siteId,
        name: LocalizedText(_localized(periodJson['name'])),
        dateRange: dateRange,
        namedEra: _string(periodJson['namedEra'], 'Named era is missing.'),
      );
      periods.add(period);

      final panoramaAssetId = _string(
        periodJson['panoramaAssetId'],
        'Panorama reference is missing.',
      );
      final contentAsset = assetManifest.assetById(panoramaAssetId);
      final captionAssetId = periodJson['captionAssetId'] as String?;
      final narrationAssetId = periodJson['narrationAssetId'] as String?;
      final captionTracks = <CaptionTrack>[];
      final narrationTracks = <NarrationTrack>[];
      if (captionAssetId != null && narrationAssetId != null) {
        final captionAsset = assetManifest.assetById(captionAssetId);
        final narrationAsset = assetManifest.assetById(narrationAssetId);
        captionIds[periodId] = captionAssetId;
        narrationIds[periodId] = narrationAssetId;
        captionTracks.add(
          CaptionTrack(
            id: captionAssetId,
            languageCode: 'en',
            path: '$assetRoot/${captionAsset.path}',
            sha256: captionAsset.sha256,
            bytes: captionAsset.bytes,
            rights: rights,
          ),
        );
        narrationTracks.add(
          NarrationTrack(
            id: narrationAssetId,
            languageCode: 'en',
            path: '$assetRoot/${narrationAsset.path}',
            sha256: narrationAsset.sha256,
            bytes: narrationAsset.bytes,
            duration: const Duration(seconds: 17),
            captionTrackId: captionAssetId,
            rights: rights,
          ),
        );
      } else if (captionAssetId != null || narrationAssetId != null) {
        throw const ContentManifestException(
          'Narration and captions must be bundled together.',
        );
      }

      experiences.add(
        ReconstructionExperience(
          id: 'experience-$periodId',
          siteId: siteId,
          periodId: periodId,
          title: period.name,
          panorama: PanoramaAsset(
            id: panoramaAssetId,
            path: '$assetRoot/${contentAsset.path}',
            fallbackPath: '$assetRoot/${contentAsset.path}',
            sha256: contentAsset.sha256,
            bytes: contentAsset.bytes,
            width: _positiveInt(
              periodJson['width'],
              'Panorama width is invalid.',
            ),
            height: _positiveInt(
              periodJson['height'],
              'Panorama height is invalid.',
            ),
            rights: rights,
          ),
          review: HistoricalReview(
            confidence: HistoricalConfidence.values.byName(
              _string(periodJson['confidence'], 'Confidence is missing.'),
            ),
            status: HistoricalReviewStatus.values.byName(
              _string(periodJson['reviewStatus'], 'Review status is missing.'),
            ),
            uncertaintyDisclosure: _string(
              periodJson['uncertaintyDisclosure'],
              'Uncertainty disclosure is missing.',
            ),
          ),
          narrationTracks: narrationTracks,
          captionTracks: captionTracks,
        ),
      );
    }

    final site = HistoricalSite(
      id: siteId,
      countryCode: _string(siteJson['countryCode'], 'Country code is missing.'),
      name: LocalizedText(_localized(siteJson['name'])),
      periods: periods,
      reconstructions: experiences,
    );
    final pack = OfflineContentPack(
      schemaVersion: 1,
      packId: _string(json['packId'], 'Timeline pack ID is missing.'),
      version: _string(json['version'], 'Timeline pack version is missing.'),
      minimumAppVersion: _string(
        json['minimumAppVersion'],
        'Minimum app version is missing.',
      ),
      site: site,
      rights: rights,
    );
    pack.validate();
    return BundledTimelineFixture(
      contentPack: pack,
      narrationAssetIds: narrationIds,
      captionAssetIds: captionIds,
    );
  }

  final OfflineContentPack contentPack;
  final Map<String, String> narrationAssetIds;
  final Map<String, String> captionAssetIds;

  HistoricalSite get site => contentPack.site;

  bool hasNarration(String periodId) => narrationAssetIds.containsKey(periodId);

  static Map<String, Object?> _object(Object? value, String message) {
    if (value is! Map) throw ContentManifestException(message);
    return Map<String, Object?>.from(value);
  }

  static List<Object?> _list(Object? value, String message) {
    if (value is! List || value.isEmpty) {
      throw ContentManifestException(message);
    }
    return List<Object?>.from(value);
  }

  static String _string(Object? value, String message) {
    if (value is! String || value.trim().isEmpty) {
      throw ContentManifestException(message);
    }
    return value;
  }

  static int _positiveInt(Object? value, String message) {
    if (value is! int || value <= 0) throw ContentManifestException(message);
    return value;
  }

  static Map<String, String> _localized(Object? value) {
    final object = _object(value, 'Localized timeline text is missing.');
    final result = <String, String>{};
    for (final entry in object.entries) {
      if (entry.value is! String || (entry.value as String).isEmpty) {
        throw const ContentManifestException('Localized text is invalid.');
      }
      result[entry.key] = entry.value as String;
    }
    return result;
  }

  static HistoricalYear _year(Map<String, Object?> value) {
    final year = _positiveInt(value['year'], 'Historical year is invalid.');
    final era = switch (value['era']) {
      'bce' => HistoricalEra.bce,
      'ce' => HistoricalEra.ce,
      _ => throw const ContentManifestException('Historical era is invalid.'),
    };
    return HistoricalYear(year, era);
  }

  static ContentRights _rights(Map<String, Object?> value) => ContentRights(
    rightsHolder: _string(value['rightsHolder'], 'Rights holder is missing.'),
    licenseName: _string(value['licenseName'], 'License name is missing.'),
    attribution: _string(value['attribution'], 'Attribution is missing.'),
    offlineRedistributionAllowed: value['offlineRedistributionAllowed'] == true,
    commercialUseAllowed: value['commercialUseAllowed'] == true,
  );
}
