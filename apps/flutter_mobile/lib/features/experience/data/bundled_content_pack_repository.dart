import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';

import '../domain/caption_cue.dart';
import '../domain/content_manifest.dart';

class ValidatedContentPack {
  const ValidatedContentPack({
    required this.manifest,
    required this.assetRoot,
    required this.captions,
  });

  final ContentManifest manifest;
  final String assetRoot;
  final List<CaptionCue> captions;

  String assetPath(ContentAsset asset) => '$assetRoot/${asset.path}';

  String get transcript => captions.map((cue) => cue.text).join(' ');
}

class BundledContentPackRepository {
  const BundledContentPackRepository([this._bundle]);

  static const assetRoot = 'assets/m3/synthetic-panorama-v1';
  final AssetBundle? _bundle;

  AssetBundle get bundle => _bundle ?? rootBundle;

  Future<ValidatedContentPack> loadAndValidate() async {
    final manifestSource = await bundle.loadString('$assetRoot/manifest.json');
    final decoded = jsonDecode(manifestSource);
    if (decoded is! Map) {
      throw const ContentManifestException('Manifest root must be an object.');
    }
    final manifest = ContentManifest.fromJson(
      Map<String, Object?>.from(decoded),
    );

    for (final asset in manifest.assets) {
      final bytes = await bundle.load('$assetRoot/${asset.path}');
      final data = bytes.buffer.asUint8List(
        bytes.offsetInBytes,
        bytes.lengthInBytes,
      );
      if (data.length != asset.bytes) {
        throw ContentManifestException('Byte length mismatch for ${asset.id}.');
      }
      final actualHash = sha256.convert(data).toString();
      if (actualHash != asset.sha256) {
        throw ContentManifestException('SHA-256 mismatch for ${asset.id}.');
      }
    }

    final subtitles = manifest.assetByKind('subtitles');
    final captionSource = await bundle.loadString(
      '$assetRoot/${subtitles.path}',
    );
    return ValidatedContentPack(
      manifest: manifest,
      assetRoot: assetRoot,
      captions: parseWebVtt(captionSource),
    );
  }
}
