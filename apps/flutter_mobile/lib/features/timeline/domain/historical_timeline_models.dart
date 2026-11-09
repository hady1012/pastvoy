import 'dart:collection';

enum HistoricalEra { bce, ce }

enum HistoricalConfidence {
  verifiedEvidence,
  expertReviewedInterpretation,
  unreviewedDemonstration,
  aiGeneratedSpeculative,
}

enum HistoricalReviewStatus {
  draft,
  underReview,
  approved,
  rejected,
  superseded,
}

class TimelineModelException implements Exception {
  const TimelineModelException(this.message);

  final String message;

  @override
  String toString() => 'TimelineModelException: $message';
}

class HistoricalYear implements Comparable<HistoricalYear> {
  HistoricalYear(this.year, this.era) {
    if (year <= 0) {
      throw const TimelineModelException('Historical years use no year zero.');
    }
  }

  final int year;
  final HistoricalEra era;

  int get chronologicalValue => era == HistoricalEra.bce ? -year : year;

  String get label => '$year ${era == HistoricalEra.bce ? 'BCE' : 'CE'}';

  @override
  int compareTo(HistoricalYear other) =>
      chronologicalValue.compareTo(other.chronologicalValue);

  @override
  bool operator ==(Object other) =>
      other is HistoricalYear && other.year == year && other.era == era;

  @override
  int get hashCode => Object.hash(year, era);
}

class HistoricalDateRange {
  HistoricalDateRange({
    required this.start,
    HistoricalYear? end,
    this.isUncertain = false,
    this.uncertaintyNote,
  }) : end = end ?? start {
    if (this.end.compareTo(start) < 0) {
      throw const TimelineModelException(
        'A historical range cannot end before it starts.',
      );
    }
    if (isUncertain && (uncertaintyNote == null || uncertaintyNote!.isEmpty)) {
      throw const TimelineModelException(
        'Uncertain dates require a visible uncertainty note.',
      );
    }
  }

  final HistoricalYear start;
  final HistoricalYear end;
  final bool isUncertain;
  final String? uncertaintyNote;

  bool get isExact => start == end && !isUncertain;

  String get label {
    final value = start == end ? start.label : '${start.label}–${end.label}';
    return isUncertain ? 'Circa $value' : value;
  }
}

class LocalizedText {
  LocalizedText(Map<String, String> values)
    : values = UnmodifiableMapView(Map<String, String>.from(values)) {
    if (this.values.isEmpty ||
        this.values.entries.any(
          (entry) => entry.key.trim().isEmpty || entry.value.trim().isEmpty,
        )) {
      throw const TimelineModelException('Localized text cannot be empty.');
    }
  }

  final Map<String, String> values;

  String resolve(String languageCode, {String fallback = 'en'}) =>
      values[languageCode] ?? values[fallback] ?? values.values.first;
}

class ContentRights {
  const ContentRights({
    required this.rightsHolder,
    required this.licenseName,
    required this.attribution,
    required this.offlineRedistributionAllowed,
    required this.commercialUseAllowed,
  });

  final String rightsHolder;
  final String licenseName;
  final String attribution;
  final bool offlineRedistributionAllowed;
  final bool commercialUseAllowed;

  void validate() {
    if (rightsHolder.trim().isEmpty ||
        licenseName.trim().isEmpty ||
        attribution.trim().isEmpty) {
      throw const TimelineModelException(
        'Rights holder, license, and attribution are required.',
      );
    }
  }
}

class SourceReference {
  SourceReference({
    required this.id,
    required this.title,
    required this.citation,
    required this.rights,
    Iterable<String> supportedClaimIds = const [],
    this.locator,
  }) : supportedClaimIds = Set.unmodifiable(supportedClaimIds) {
    if (id.isEmpty || title.isEmpty || citation.isEmpty) {
      throw const TimelineModelException('Source metadata is incomplete.');
    }
    rights.validate();
  }

  final String id;
  final String title;
  final String citation;
  final String? locator;
  final Set<String> supportedClaimIds;
  final ContentRights rights;
}

class HistoricalReview {
  HistoricalReview({
    required this.confidence,
    required this.status,
    required this.uncertaintyDisclosure,
    Iterable<String> sourceIds = const [],
    this.reviewerName,
    this.reviewerQualification,
    this.reviewedAt,
  }) : sourceIds = Set.unmodifiable(sourceIds) {
    if (uncertaintyDisclosure.trim().isEmpty) {
      throw const TimelineModelException(
        'Every reconstruction requires an uncertainty disclosure.',
      );
    }
    if (status == HistoricalReviewStatus.approved &&
        (reviewerName == null ||
            reviewerName!.isEmpty ||
            reviewerQualification == null ||
            reviewerQualification!.isEmpty ||
            reviewedAt == null ||
            this.sourceIds.isEmpty)) {
      throw const TimelineModelException(
        'Approved reviews require a qualified reviewer, date, and sources.',
      );
    }
    if (confidence == HistoricalConfidence.verifiedEvidence &&
        status != HistoricalReviewStatus.approved) {
      throw const TimelineModelException(
        'Verified evidence must have an approved historical review.',
      );
    }
  }

  final HistoricalConfidence confidence;
  final HistoricalReviewStatus status;
  final String uncertaintyDisclosure;
  final Set<String> sourceIds;
  final String? reviewerName;
  final String? reviewerQualification;
  final DateTime? reviewedAt;
}

bool isSafeOfflineAssetPath(String path) {
  if (path.isEmpty || path.startsWith('/') || path.startsWith(r'\')) {
    return false;
  }
  if (path.contains(r'\') || path.contains(':')) return false;
  return !path.split('/').any((part) => part.isEmpty || part == '..');
}

void _validateAsset({
  required String id,
  required String path,
  required String sha256,
  required int bytes,
  required ContentRights rights,
}) {
  if (id.isEmpty ||
      !isSafeOfflineAssetPath(path) ||
      !RegExp(r'^[0-9a-f]{64}$').hasMatch(sha256) ||
      bytes <= 0) {
    throw const TimelineModelException('Offline asset metadata is invalid.');
  }
  rights.validate();
  if (!rights.offlineRedistributionAllowed) {
    throw const TimelineModelException(
      'Offline packs cannot include assets without redistribution rights.',
    );
  }
}

class PanoramaAsset {
  PanoramaAsset({
    required this.id,
    required this.path,
    required this.fallbackPath,
    required this.sha256,
    required this.bytes,
    required this.width,
    required this.height,
    required this.rights,
    this.initialYawDegrees = 0,
  }) {
    _validateAsset(
      id: id,
      path: path,
      sha256: sha256,
      bytes: bytes,
      rights: rights,
    );
    if (!isSafeOfflineAssetPath(fallbackPath) || width <= 0 || height <= 0) {
      throw const TimelineModelException(
        'Panorama dimensions or fallback are invalid.',
      );
    }
  }

  final String id;
  final String path;
  final String fallbackPath;
  final String sha256;
  final int bytes;
  final int width;
  final int height;
  final double initialYawDegrees;
  final ContentRights rights;
}

class CaptionTrack {
  CaptionTrack({
    required this.id,
    required this.languageCode,
    required this.path,
    required this.sha256,
    required this.bytes,
    required this.rights,
  }) {
    _validateAsset(
      id: id,
      path: path,
      sha256: sha256,
      bytes: bytes,
      rights: rights,
    );
    if (languageCode.isEmpty) {
      throw const TimelineModelException('Caption language is required.');
    }
  }

  final String id;
  final String languageCode;
  final String path;
  final String sha256;
  final int bytes;
  final ContentRights rights;
}

class NarrationTrack {
  NarrationTrack({
    required this.id,
    required this.languageCode,
    required this.path,
    required this.sha256,
    required this.bytes,
    required this.duration,
    required this.captionTrackId,
    required this.rights,
  }) {
    _validateAsset(
      id: id,
      path: path,
      sha256: sha256,
      bytes: bytes,
      rights: rights,
    );
    if (languageCode.isEmpty ||
        duration <= Duration.zero ||
        captionTrackId.isEmpty) {
      throw const TimelineModelException('Narration metadata is incomplete.');
    }
  }

  final String id;
  final String languageCode;
  final String path;
  final String sha256;
  final int bytes;
  final Duration duration;
  final String captionTrackId;
  final ContentRights rights;
}

class HistoricalPeriod implements Comparable<HistoricalPeriod> {
  HistoricalPeriod({
    required this.id,
    required this.siteId,
    required this.name,
    this.dateRange,
    this.namedEra,
    this.isAvailableOffline = true,
  }) {
    if (id.isEmpty ||
        siteId.isEmpty ||
        (dateRange == null && namedEra == null)) {
      throw const TimelineModelException(
        'A period requires identifiers and a date or named era.',
      );
    }
  }

  final String id;
  final String siteId;
  final LocalizedText name;
  final HistoricalDateRange? dateRange;
  final String? namedEra;
  final bool isAvailableOffline;

  @override
  int compareTo(HistoricalPeriod other) {
    final thisStart = dateRange?.start.chronologicalValue;
    final otherStart = other.dateRange?.start.chronologicalValue;
    if (thisStart != null && otherStart != null) {
      final comparison = thisStart.compareTo(otherStart);
      if (comparison != 0) return comparison;
    } else if (thisStart != null) {
      return -1;
    } else if (otherStart != null) {
      return 1;
    }
    return id.compareTo(other.id);
  }
}

class ReconstructionExperience {
  ReconstructionExperience({
    required this.id,
    required this.siteId,
    required this.periodId,
    required this.title,
    required this.panorama,
    required this.review,
    Iterable<NarrationTrack> narrationTracks = const [],
    Iterable<CaptionTrack> captionTracks = const [],
  }) : narrationTracks = List.unmodifiable(narrationTracks),
       captionTracks = List.unmodifiable(captionTracks) {
    if (id.isEmpty || siteId.isEmpty || periodId.isEmpty) {
      throw const TimelineModelException(
        'Reconstruction identifiers are required.',
      );
    }
    final captionIds = this.captionTracks.map((track) => track.id).toSet();
    if (this.narrationTracks.any(
      (track) => !captionIds.contains(track.captionTrackId),
    )) {
      throw const TimelineModelException(
        'Every narration track must reference a bundled caption track.',
      );
    }
  }

  final String id;
  final String siteId;
  final String periodId;
  final LocalizedText title;
  final PanoramaAsset panorama;
  final HistoricalReview review;
  final List<NarrationTrack> narrationTracks;
  final List<CaptionTrack> captionTracks;
}

class HistoricalSite {
  HistoricalSite({
    required this.id,
    required this.countryCode,
    required this.name,
    Iterable<HistoricalPeriod> periods = const [],
    Iterable<ReconstructionExperience> reconstructions = const [],
  }) : periods = List.unmodifiable(periods),
       reconstructions = List.unmodifiable(reconstructions) {
    if (id.isEmpty || countryCode.length != 2) {
      throw const TimelineModelException(
        'Site ID and ISO country code are required.',
      );
    }
    if (this.periods.any((period) => period.siteId != id) ||
        this.reconstructions.any((experience) => experience.siteId != id)) {
      throw const TimelineModelException(
        'Timeline entries must belong to their site.',
      );
    }
    final periodIds = this.periods.map((period) => period.id).toSet();
    if (periodIds.length != this.periods.length ||
        this.reconstructions.any(
          (experience) => !periodIds.contains(experience.periodId),
        )) {
      throw const TimelineModelException(
        'Timeline periods must be unique and referenced by reconstructions.',
      );
    }
  }

  final String id;
  final String countryCode;
  final LocalizedText name;
  final List<HistoricalPeriod> periods;
  final List<ReconstructionExperience> reconstructions;

  List<HistoricalPeriod> get orderedPeriods {
    final result = periods.toList()..sort();
    return List.unmodifiable(result);
  }

  ReconstructionExperience? reconstructionFor(String periodId) {
    for (final experience in reconstructions) {
      if (experience.periodId == periodId) return experience;
    }
    return null;
  }
}

class OfflineContentPack {
  OfflineContentPack({
    required this.schemaVersion,
    required this.packId,
    required this.version,
    required this.minimumAppVersion,
    required this.site,
    required this.rights,
    Iterable<SourceReference> sources = const [],
  }) : sources = List.unmodifiable(sources);

  final int schemaVersion;
  final String packId;
  final String version;
  final String minimumAppVersion;
  final HistoricalSite site;
  final ContentRights rights;
  final List<SourceReference> sources;

  void validate() {
    if (schemaVersion != 1 ||
        packId.isEmpty ||
        version.isEmpty ||
        minimumAppVersion.isEmpty) {
      throw const TimelineModelException('Offline pack metadata is invalid.');
    }
    rights.validate();
    if (!rights.offlineRedistributionAllowed) {
      throw const TimelineModelException(
        'Offline pack rights do not allow distribution.',
      );
    }
    final sourceIds = sources.map((source) => source.id).toSet();
    if (sourceIds.length != sources.length) {
      throw const TimelineModelException('Source identifiers must be unique.');
    }
    if (sources.any((source) => !source.rights.offlineRedistributionAllowed)) {
      throw const TimelineModelException(
        'Bundled source metadata lacks offline redistribution rights.',
      );
    }
    for (final experience in site.reconstructions) {
      if (!sourceIds.containsAll(experience.review.sourceIds)) {
        throw const TimelineModelException(
          'A historical review references a missing source.',
        );
      }
    }
  }
}
