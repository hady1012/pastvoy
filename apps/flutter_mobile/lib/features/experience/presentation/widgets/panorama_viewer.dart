import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PanoramaViewer extends StatefulWidget {
  const PanoramaViewer({required this.assetPath, super.key});

  final String assetPath;

  @override
  State<PanoramaViewer> createState() => _PanoramaViewerState();
}

class _PanoramaViewerState extends State<PanoramaViewer> {
  ui.Image? _image;
  Object? _loadError;
  double _yaw = 0.08;
  double _pitch = 0;
  double _zoom = 1;
  double _gestureZoom = 1;
  bool _staticFallback = false;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  Future<void> _loadImage() async {
    try {
      final bytes = await rootBundle.load(widget.assetPath);
      final codec = await ui.instantiateImageCodec(
        bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes),
      );
      final frame = await codec.getNextFrame();
      if (!mounted) {
        frame.image.dispose();
        return;
      }
      setState(() => _image = frame.image);
    } catch (error) {
      if (mounted) setState(() => _loadError = error);
    }
  }

  void _reset() {
    setState(() {
      _yaw = 0.08;
      _pitch = 0;
      _zoom = 1;
      _gestureZoom = 1;
    });
  }

  void _changeZoom(double delta) {
    setState(() => _zoom = (_zoom + delta).clamp(1, 3));
  }

  @override
  void dispose() {
    _image?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final image = _image;
    return Semantics(
      key: const Key('panorama-viewer'),
      label: _staticFallback ? 'Static synthetic panorama fallback' : 'Interactive synthetic 360 degree panorama. Drag to rotate and pinch to zoom.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 16 / 10,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: ColoredBox(
                color: const Color(0xFF102A25),
                child: _buildViewport(image),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              IconButton.filledTonal(
                key: const Key('panorama-zoom-out'),
                tooltip: 'Zoom out',
                onPressed: image == null || _staticFallback
                    ? null
                    : () => _changeZoom(-0.25),
                icon: const Icon(Icons.zoom_out_rounded),
              ),
              FilledButton.tonalIcon(
                key: const Key('panorama-reset'),
                onPressed: image == null || _staticFallback ? null : _reset,
                icon: const Icon(Icons.center_focus_strong_rounded),
                label: const Text('Reset view'),
              ),
              IconButton.filledTonal(
                key: const Key('panorama-zoom-in'),
                tooltip: 'Zoom in',
                onPressed: image == null || _staticFallback
                    ? null
                    : () => _changeZoom(0.25),
                icon: const Icon(Icons.zoom_in_rounded),
              ),
              OutlinedButton.icon(
                key: const Key('panorama-fallback-toggle'),
                onPressed: _loadError != null
                    ? null
                    : () => setState(() => _staticFallback = !_staticFallback),
                icon: Icon(
                  _staticFallback
                      ? Icons.threesixty_rounded
                      : Icons.image_outlined,
                ),
                label: Text(
                  _staticFallback ? 'Interactive view' : 'Static fallback',
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            _staticFallback
                ? 'Static fallback is active. The full synthetic fixture remains visible without motion controls.'
                : 'Drag to look around · Pinch or use zoom controls · ${_zoom.toStringAsFixed(2)}×',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildViewport(ui.Image? image) {
    if (_loadError != null) {
      return const _ViewerMessage(
        icon: Icons.broken_image_outlined,
        title: 'Interactive image unavailable',
        message: 'Use the accessible transcript and provenance details below.',
      );
    }
    if (_staticFallback) {
      return image == null
          ? const _ViewerMessage(
              icon: Icons.image_outlined,
              title: 'Static fallback',
              message: 'Loading the bundled synthetic fixture…',
            )
          : RawImage(image: image, fit: BoxFit.cover);
    }
    if (image == null) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('Loading verified offline panorama…'),
          ],
        ),
      );
    }
    return GestureDetector(
      key: const Key('interactive-panorama'),
      behavior: HitTestBehavior.opaque,
      onScaleStart: (_) => _gestureZoom = _zoom,
      onScaleUpdate: (details) {
        setState(() {
          _yaw = (_yaw - details.focalPointDelta.dx / 900) % 1;
          _pitch = (_pitch + details.focalPointDelta.dy / 600).clamp(-1, 1);
          _zoom = (_gestureZoom * details.scale).clamp(1, 3);
        });
      },
      child: CustomPaint(
        key: const Key('panorama-paint'),
        painter: _PanoramaPainter(
          image: image,
          yaw: _yaw,
          pitch: _pitch,
          zoom: _zoom,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _ViewerMessage extends StatelessWidget {
  const _ViewerMessage({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 40),
            const SizedBox(height: 10),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}

class _PanoramaPainter extends CustomPainter {
  const _PanoramaPainter({
    required this.image,
    required this.yaw,
    required this.pitch,
    required this.zoom,
  });

  final ui.Image image;
  final double yaw;
  final double pitch;
  final double zoom;

  @override
  void paint(Canvas canvas, Size size) {
    final sourceWidth = image.width / (4 * zoom);
    final requestedHeight = sourceWidth * size.height / size.width;
    final sourceHeight = math.min(requestedHeight, image.height.toDouble());
    final maxTop = image.height - sourceHeight;
    final sourceTop = maxTop * ((pitch + 1) / 2);
    final start = ((yaw % 1 + 1) % 1) * image.width;
    final firstWidth = math.min(sourceWidth, image.width - start);
    final firstDestinationWidth = size.width * firstWidth / sourceWidth;
    final paint = Paint()..filterQuality = FilterQuality.medium;

    canvas.drawImageRect(
      image,
      Rect.fromLTWH(start, sourceTop, firstWidth, sourceHeight),
      Rect.fromLTWH(0, 0, firstDestinationWidth, size.height),
      paint,
    );
    final remaining = sourceWidth - firstWidth;
    if (remaining > 0) {
      canvas.drawImageRect(
        image,
        Rect.fromLTWH(0, sourceTop, remaining, sourceHeight),
        Rect.fromLTWH(
          firstDestinationWidth,
          0,
          size.width - firstDestinationWidth,
          size.height,
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _PanoramaPainter oldDelegate) =>
      image != oldDelegate.image ||
      yaw != oldDelegate.yaw ||
      pitch != oldDelegate.pitch ||
      zoom != oldDelegate.zoom;
}
