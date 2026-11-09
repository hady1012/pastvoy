import 'dart:ui' as ui;

import 'package:flutter/services.dart';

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
    final bytes = await bundle.load(asset.path);
    if (request.isCancelled) throw StateError('Panorama load cancelled.');
    final codec = await ui.instantiateImageCodec(
      bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes),
    );
    try {
      final frame = await codec.getNextFrame();
      if (request.isCancelled) {
        frame.image.dispose();
        throw StateError('Panorama load cancelled.');
      }
      return LoadedPanorama(assetId: asset.id, handle: frame.image);
    } finally {
      codec.dispose();
    }
  }

  @override
  Future<void> release(LoadedPanorama panorama) async {
    final image = panorama.handle;
    if (image is ui.Image) image.dispose();
  }
}
