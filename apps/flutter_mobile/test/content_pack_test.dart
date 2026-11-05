import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/features/experience/data/bundled_content_pack_repository.dart';
import 'package:flutter_mobile/features/experience/domain/caption_cue.dart';
import 'package:flutter_mobile/features/experience/domain/content_manifest.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('parses WebVTT captions and resolves cue boundaries', () {
    final captions = parseWebVtt('''
WEBVTT

00:00.000 --> 00:01.000
First cue.

00:01.000 --> 00:02.500
Second cue.
''');

    expect(captions, hasLength(2));
    expect(captions.first.contains(const Duration(milliseconds: 999)), isTrue);
    expect(captions.first.contains(const Duration(seconds: 1)), isFalse);
    expect(captions.last.text, 'Second cue.');
  });

  test('validates every bundled M3 asset and provenance record', () async {
    final pack = await const BundledContentPackRepository().loadAndValidate();

    expect(pack.manifest.packId, 'synthetic-panorama-v1');
    expect(pack.manifest.syntheticFixture, isTrue);
    expect(pack.manifest.historicalClaim, 'No historical claim is made.');
    expect(pack.manifest.assets, hasLength(5));
    expect(pack.captions, hasLength(3));
    expect(pack.transcript, contains('does not depict a real place'));
  });

  test('rejects an unsafe asset path before loading content', () async {
    final source = await rootBundle.loadString(
      '${BundledContentPackRepository.assetRoot}/manifest.json',
    );
    final json = jsonDecode(source) as Map<String, dynamic>;
    final assets = json['assets'] as List<dynamic>;
    (assets.first as Map<String, dynamic>)['path'] = '../private.key';

    expect(
      () => ContentManifest.fromJson(Map<String, Object?>.from(json)),
      throwsA(isA<ContentManifestException>()),
    );
  });
}
