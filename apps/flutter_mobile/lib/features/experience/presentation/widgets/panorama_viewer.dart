import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../../core/performance/performance_trace.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../timeline/domain/timeline_selection_controller.dart';

class PanoramaViewer extends StatefulWidget {
  const PanoramaViewer({
    required this.image,
    required this.orientation,
    required this.onOrientationChanged,
    this.onInteractionEnd,
    this.loadError,
    this.traceAssetId,
    this.traceCorrelationId,
    this.resetOrientation = const CameraOrientation(
      yawDegrees: 28.8,
      pitchDegrees: 0,
      fieldOfViewDegrees: 75,
    ),
    super.key,
  });

  final ui.Image? image;
  final Object? loadError;
  final CameraOrientation orientation;
  final CameraOrientation resetOrientation;
  final ValueChanged<CameraOrientation> onOrientationChanged;
  final VoidCallback? onInteractionEnd;
  final String? traceAssetId;
  final String? traceCorrelationId;

  @override
  State<PanoramaViewer> createState() => _PanoramaViewerState();
}

class _PanoramaViewerState extends State<PanoramaViewer> {
  late CameraOrientation _orientation;
  double _gestureFieldOfView = 75;
  bool _staticFallback = false;
  String? _reportedFrameCorrelationId;

  @override
  void initState() {
    super.initState();
    _orientation = widget.orientation;
    _scheduleFirstUsableFrame();
  }

  @override
  void didUpdateWidget(covariant PanoramaViewer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.orientation != widget.orientation) {
      _orientation = widget.orientation;
    }
    if (oldWidget.image != widget.image ||
        oldWidget.traceCorrelationId != widget.traceCorrelationId) {
      _scheduleFirstUsableFrame();
    }
  }

  void _scheduleFirstUsableFrame() {
    final correlationId = widget.traceCorrelationId;
    if (widget.image == null ||
        correlationId == null ||
        correlationId == _reportedFrameCorrelationId) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          widget.image == null ||
          widget.traceCorrelationId != correlationId ||
          _reportedFrameCorrelationId == correlationId) {
        return;
      }
      _reportedFrameCorrelationId = correlationId;
      PerformanceTrace.instant(
        'first_usable_panorama_frame',
        correlationId: correlationId,
        fields: {
          if (widget.traceAssetId != null) 'asset_id': widget.traceAssetId,
        },
      );
    });
  }

  void _reset() {
    _gestureFieldOfView = widget.resetOrientation.fieldOfViewDegrees;
    _updateOrientation(widget.resetOrientation, commit: true);
  }

  void _changeZoom(double delta) {
    _updateOrientation(
      CameraOrientation.normalized(
        yawDegrees: _orientation.yawDegrees,
        pitchDegrees: _orientation.pitchDegrees,
        fieldOfViewDegrees: (_orientation.fieldOfViewDegrees + delta).clamp(
          25,
          75,
        ),
      ),
      commit: true,
    );
  }

  void _updateOrientation(
    CameraOrientation orientation, {
    bool commit = false,
  }) {
    setState(() => _orientation = orientation);
    widget.onOrientationChanged(orientation);
    if (commit) widget.onInteractionEnd?.call();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final image = widget.image;
    final zoom = 75 / _orientation.fieldOfViewDegrees;
    return Semantics(
      key: const Key('panorama-viewer'),
      label: _staticFallback
          ? localizations.staticPanoramaSemantics
          : localizations.interactivePanoramaSemantics,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 16 / 10,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: ColoredBox(
                color: const Color(0xFF102A25),
                child: _buildViewport(image, zoom),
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
                tooltip: localizations.zoomOutTooltip,
                onPressed: image == null || _staticFallback
                    ? null
                    : () => _changeZoom(12.5),
                icon: const Icon(Icons.zoom_out_rounded),
              ),
              FilledButton.tonalIcon(
                key: const Key('panorama-reset'),
                onPressed: image == null || _staticFallback ? null : _reset,
                icon: const Icon(Icons.center_focus_strong_rounded),
                label: Text(localizations.resetView),
              ),
              IconButton.filledTonal(
                key: const Key('panorama-zoom-in'),
                tooltip: localizations.zoomInTooltip,
                onPressed: image == null || _staticFallback
                    ? null
                    : () => _changeZoom(-12.5),
                icon: const Icon(Icons.zoom_in_rounded),
              ),
              OutlinedButton.icon(
                key: const Key('panorama-fallback-toggle'),
                onPressed: image == null
                    ? null
                    : () => setState(() => _staticFallback = !_staticFallback),
                icon: Icon(
                  _staticFallback
                      ? Icons.threesixty_rounded
                      : Icons.image_outlined,
                ),
                label: Text(
                  _staticFallback
                      ? localizations.interactiveView
                      : localizations.staticFallback,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            _staticFallback
                ? localizations.staticFallbackActive
                : localizations.panoramaGestureInstructions(
                    zoom.toStringAsFixed(2),
                  ),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }

  Widget _buildViewport(ui.Image? image, double zoom) {
    final localizations = AppLocalizations.of(context);
    if (widget.loadError != null && image == null) {
      return _ViewerMessage(
        icon: Icons.broken_image_outlined,
        title: localizations.interactiveImageUnavailable,
        message: localizations.interactiveImageUnavailableGuidance,
      );
    }
    if (_staticFallback) {
      return image == null
          ? _ViewerMessage(
              icon: Icons.image_outlined,
              title: localizations.staticFallback,
              message: localizations.loadingBundledSyntheticFixture,
            )
          : RawImage(image: image, fit: BoxFit.cover);
    }
    if (image == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 12),
            Text(localizations.loadingVerifiedOfflinePanorama),
          ],
        ),
      );
    }
    return GestureDetector(
      key: const Key('interactive-panorama'),
      behavior: HitTestBehavior.opaque,
      onScaleStart: (_) {
        _gestureFieldOfView = _orientation.fieldOfViewDegrees;
      },
      onScaleUpdate: (details) {
        _updateOrientation(
          CameraOrientation.normalized(
            yawDegrees:
                _orientation.yawDegrees - details.focalPointDelta.dx / 2.5,
            pitchDegrees:
                _orientation.pitchDegrees + details.focalPointDelta.dy / 4,
            fieldOfViewDegrees: (_gestureFieldOfView / details.scale).clamp(
              25,
              75,
            ),
          ),
        );
      },
      onScaleEnd: (_) => widget.onInteractionEnd?.call(),
      child: CustomPaint(
        key: const Key('panorama-paint'),
        painter: _PanoramaPainter(
          image: image,
          yaw: _orientation.yawDegrees / 360,
          pitch: _orientation.pitchDegrees / 90,
          zoom: zoom,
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
