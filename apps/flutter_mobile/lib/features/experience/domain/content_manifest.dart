class ContentManifestException implements Exception {
  const ContentManifestException(this.message);

  final String message;

  @override
  String toString() => 'ContentManifestException: $message';
}

class ContentAsset {
  const ContentAsset({
    required this.id,
    required this.kind,
    required this.path,
    required this.mediaType,
    required this.bytes,
    required this.sha256,
  });

  factory ContentAsset.fromJson(Map<String, Object?> json) {
    final id = json['id'];
    final kind = json['kind'];
    final path = json['path'];
    final mediaType = json['mediaType'];
    final bytes = json['bytes'];
    final hash = json['sha256'];
    if (id is! String ||
        id.isEmpty ||
        kind is! String ||
        kind.isEmpty ||
        path is! String ||
        !_isSafeRelativePath(path) ||
        mediaType is! String ||
        mediaType.isEmpty ||
        bytes is! int ||
        bytes <= 0 ||
        hash is! String ||
        !RegExp(r'^[0-9a-f]{64}$').hasMatch(hash)) {
      throw const ContentManifestException('Asset metadata is invalid.');
    }
    return ContentAsset(
      id: id,
      kind: kind,
      path: path,
      mediaType: mediaType,
      bytes: bytes,
      sha256: hash,
    );
  }

  final String id;
  final String kind;
  final String path;
  final String mediaType;
  final int bytes;
  final String sha256;

  static bool _isSafeRelativePath(String path) {
    if (path.isEmpty || path.startsWith('/') || path.startsWith('\\')) {
      return false;
    }
    if (path.contains('\\') || path.contains(':')) return false;
    return !path
        .split('/')
        .any((segment) => segment == '..' || segment.isEmpty);
  }
}

class ContentLicense {
  const ContentLicense({
    required this.owner,
    required this.name,
    required this.attribution,
    required this.offlineRedistributionAllowed,
  });

  factory ContentLicense.fromJson(Map<String, Object?> json) {
    final owner = json['owner'];
    final name = json['licenseName'];
    final attribution = json['attribution'];
    final offline = json['offlineRedistributionAllowed'];
    if (owner is! String ||
        owner.isEmpty ||
        name is! String ||
        name.isEmpty ||
        attribution is! String ||
        attribution.isEmpty ||
        offline is! bool) {
      throw const ContentManifestException('License metadata is incomplete.');
    }
    return ContentLicense(
      owner: owner,
      name: name,
      attribution: attribution,
      offlineRedistributionAllowed: offline,
    );
  }

  final String owner;
  final String name;
  final String attribution;
  final bool offlineRedistributionAllowed;
}

class ContentManifest {
  const ContentManifest({
    required this.packId,
    required this.title,
    required this.description,
    required this.evidenceConfidence,
    required this.syntheticFixture,
    required this.historicalClaim,
    required this.assets,
    required this.license,
    required this.reviewStatus,
  });

  factory ContentManifest.fromJson(Map<String, Object?> json) {
    if (json['schemaVersion'] != 1) {
      throw const ContentManifestException('Unsupported schema version.');
    }
    final packId = json['packId'];
    final title = _localizedEnglish(json['title']);
    final description = _localizedEnglish(json['description']);
    final confidence = json['evidenceConfidence'];
    final synthetic = json['syntheticFixture'];
    final historicalClaim = json['historicalClaim'];
    final rawAssets = json['assets'];
    final rawLicense = json['license'];
    final rawReviewed = json['reviewed'];
    if (packId is! String ||
        packId.isEmpty ||
        confidence is! String ||
        confidence.isEmpty ||
        synthetic is! bool ||
        !synthetic ||
        historicalClaim is! String ||
        historicalClaim.isEmpty ||
        rawAssets is! List ||
        rawLicense is! Map ||
        rawReviewed is! Map) {
      throw const ContentManifestException('Manifest metadata is invalid.');
    }

    final assets = rawAssets
        .map((asset) {
          if (asset is! Map) {
            throw const ContentManifestException('Asset entry is invalid.');
          }
          return ContentAsset.fromJson(Map<String, Object?>.from(asset));
        })
        .toList(growable: false);
    final ids = assets.map((asset) => asset.id).toSet();
    if (ids.length != assets.length) {
      throw const ContentManifestException('Asset identifiers must be unique.');
    }
    const requiredKinds = {
      'panorama',
      'fallback_image',
      'narration',
      'subtitles',
    };
    if (!requiredKinds.every(
      (kind) => assets.any((asset) => asset.kind == kind),
    )) {
      throw const ContentManifestException(
        'Required offline assets are missing.',
      );
    }

    final reviewStatus = rawReviewed['status'];
    if (reviewStatus is! String || reviewStatus.isEmpty) {
      throw const ContentManifestException('Review status is missing.');
    }
    final license = ContentLicense.fromJson(
      Map<String, Object?>.from(rawLicense),
    );
    if (!license.offlineRedistributionAllowed) {
      throw const ContentManifestException(
        'Fixture is not licensed for offline redistribution.',
      );
    }

    return ContentManifest(
      packId: packId,
      title: title,
      description: description,
      evidenceConfidence: confidence,
      syntheticFixture: synthetic,
      historicalClaim: historicalClaim,
      assets: assets,
      license: license,
      reviewStatus: reviewStatus,
    );
  }

  final String packId;
  final String title;
  final String description;
  final String evidenceConfidence;
  final bool syntheticFixture;
  final String historicalClaim;
  final List<ContentAsset> assets;
  final ContentLicense license;
  final String reviewStatus;

  ContentAsset assetById(String id) =>
      assets.firstWhere((asset) => asset.id == id);

  ContentAsset assetByKind(String kind) =>
      assets.firstWhere((asset) => asset.kind == kind);

  static String _localizedEnglish(Object? value) {
    if (value is! Map ||
        value['en'] is! String ||
        (value['en'] as String).isEmpty) {
      throw const ContentManifestException(
        'English localized text is missing.',
      );
    }
    return value['en'] as String;
  }
}
