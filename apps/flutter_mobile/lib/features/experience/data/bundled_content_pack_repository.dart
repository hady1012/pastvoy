import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';

import '../../../core/performance/performance_trace.dart';
import '../../timeline/data/bundled_timeline_fixture.dart';
import '../domain/caption_cue.dart';
import '../domain/content_manifest.dart';

class ValidatedContentPack {
  const ValidatedContentPack({
    required this.manifest,
    required this.assetRoot,
    required this.captions,
    required this.timeline,
  });

  final ContentManifest manifest;
  final String assetRoot;
  final List<CaptionCue> captions;
  final BundledTimelineFixture timeline;

  String assetPath(ContentAsset asset) => '$assetRoot/${asset.path}';

  String get transcript => captions.map((cue) => cue.text).join(' ');
}

class BundledContentPackRepository {
  const BundledContentPackRepository([this._bundle]);

  static const assetRoot = 'assets/m3/synthetic-panorama-v1';
  final AssetBundle? _bundle;

  AssetBundle get bundle => _bundle ?? rootBundle;

  Future<ValidatedContentPack> loadAndValidate() async {
    final validationSpan = PerformanceTrace.startSpan(
      'content_pack_validation',
    );
    try {
      final manifestSource = await bundle.loadString(
        '$assetRoot/manifest.json',
      );
      final decoded = jsonDecode(manifestSource);
      if (decoded is! Map) {
        throw const ContentManifestException(
          'Manifest root must be an object.',
        );
      }
      final manifest = ContentManifest.fromJson(
        Map<String, Object?>.from(decoded),
      );

      for (final asset in manifest.assets) {
        final assetSpan = PerformanceTrace.startSpan(
          'asset_integrity_validation',
          fields: {'asset_id': asset.id, 'asset_kind': asset.kind},
        );
        try {
          final bytes = await bundle.load('$assetRoot/${asset.path}');
          final data = bytes.buffer.asUint8List(
            bytes.offsetInBytes,
            bytes.lengthInBytes,
          );
          if (data.length != asset.bytes) {
            throw ContentManifestException(
              'Byte length mismatch for ${asset.id}.',
            );
          }
          final actualHash = sha256.convert(data).toString();
          if (actualHash != asset.sha256) {
            throw ContentManifestException('SHA-256 mismatch for ${asset.id}.');
          }
          assetSpan.finish(fields: {'byte_length': data.length});
        } catch (_) {
          assetSpan.finish(outcome: 'failed');
          rethrow;
        }
      }

      final subtitles = manifest.assetByKind('subtitles');
      final captionSource = await bundle.loadString(
        '$assetRoot/${subtitles.path}',
      );
      final timelineSource = await bundle.loadString(
        '$assetRoot/timeline-manifest.json',
      );
      final timelineDecoded = jsonDecode(timelineSource);
      if (timelineDecoded is! Map) {
        throw const ContentManifestException(
          'Timeline manifest root must be an object.',
        );
      }
      final timeline = BundledTimelineFixture.fromJson(
        json: Map<String, Object?>.from(timelineDecoded),
        assetManifest: manifest,
        assetRoot: assetRoot,
      );
      final pack = ValidatedContentPack(
        manifest: manifest,
        assetRoot: assetRoot,
        captions: parseWebVtt(captionSource),
        timeline: timeline,
      );
      validationSpan.finish(fields: {'asset_count': manifest.assets.length});
      return pack;
    } catch (_) {
      validationSpan.finish(outcome: 'failed');
      rethrow;
    }
  }
}
