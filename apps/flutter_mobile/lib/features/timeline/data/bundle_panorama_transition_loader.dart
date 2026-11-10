import 'dart:ui' as ui;

import 'package:flutter/services.dart';

import '../../../core/performance/performance_trace.dart';
import '../domain/historical_timeline_models.dart';
import '../domain/timeline_selection_controller.dart';

class BundlePanoramaTransitionLoader implements PanoramaTransitionLoader {
  const BundlePanoramaTransitionLoader([this._bundle]);

  final AssetBundle? _bundle;

  AssetBundle get bundle => _bundle ?? rootBundle;

  @override
  Future<LoadedPanorama> load(
    PanoramaAsset asset,
    PanoramaLoadRequest request,
  ) async {
    final correlationId =
        request.correlationId ?? PerformanceTrace.newCorrelationId('panorama');
    final loadSpan = PerformanceTrace.startSpan(
      'panorama_asset_load',
      correlationId: correlationId,
      fields: {'asset_id': asset.id},
    );
    late final ByteData bytes;
    try {
      bytes = await bundle.load(asset.path);
      loadSpan.finish(fields: {'byte_length': bytes.lengthInBytes});
    } catch (_) {
      loadSpan.finish(outcome: 'failed');
      rethrow;
    }
    if (request.isCancelled) throw StateError('Panorama load cancelled.');
    final decodeSpan = PerformanceTrace.startSpan(
      'panorama_decode',
      correlationId: correlationId,
      fields: {'asset_id': asset.id},
    );
    ui.Codec? codec;
    try {
      codec = await ui.instantiateImageCodec(
        bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes),
      );
      final frame = await codec.getNextFrame();
      if (request.isCancelled) {
        frame.image.dispose();
        decodeSpan.finish(outcome: 'cancelled');
        throw StateError('Panorama load cancelled.');
      }
      decodeSpan.finish(
        fields: {
          'decoded_width': frame.image.width,
          'decoded_height': frame.image.height,
        },
      );
      return LoadedPanorama(
        assetId: asset.id,
        handle: frame.image,
        correlationId: correlationId,
      );
    } catch (_) {
      decodeSpan.finish(outcome: 'failed');
      rethrow;
    } finally {
      codec?.dispose();
    }
  }

  @override
  Future<void> release(LoadedPanorama panorama) async {
    final span = PerformanceTrace.startSpan(
      'panorama_resource_disposal',
      correlationId:
          panorama.correlationId ??
          PerformanceTrace.newCorrelationId('panorama-disposal'),
      fields: {'asset_id': panorama.assetId},
    );
    final image = panorama.handle;
    if (image is ui.Image) image.dispose();
    span.finish();
  }
}
