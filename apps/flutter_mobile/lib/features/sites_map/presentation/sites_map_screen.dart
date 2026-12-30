import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../l10n/app_localizations.dart';
import '../../discover/data/destination_coordinates.dart';
import '../../discover/domain/destination.dart';
import '../domain/map_layout.dart';

/// An offline world map with a marker for every destination.
class SitesMapScreen extends StatefulWidget {
  const SitesMapScreen({
    required this.destinations,
    required this.onOpen,
    super.key,
  });

  final List<Destination> destinations;
  final ValueChanged<Destination> onOpen;

  @override
  State<SitesMapScreen> createState() => _SitesMapScreenState();
}

class _SitesMapScreenState extends State<SitesMapScreen> {
  static const _landAsset = 'assets/map/world_land.json';
  static const _maxScale = 80.0;

  final _transform = TransformationController();
  List<List<double>> _land = const [];
  Size? _viewport;
  Destination? _selected;

  @override
  void initState() {
    super.initState();
    _loadLand();
  }

  @override
  void dispose() {
    _transform.dispose();
    super.dispose();
  }

  /// The markers work without the coastline, so a failed load is not fatal.
  Future<void> _loadLand() async {
    try {
      final data = await rootBundle.load(_landAsset);
      final json = jsonDecode(
        utf8.decode(data.buffer.asUint8List()),
      ) as Map<String, dynamic>;
      final land = [
        for (final ring in json['rings'] as List<dynamic>)
          [for (final value in ring as List) (value as num).toDouble()],
      ];
      if (mounted) setState(() => _land = land);
    } on Exception catch (error) {
      debugPrint('$_landAsset: $error');
    }
  }

  void _moveTo(Offset point, double scale, Size map, Size viewport) {
    final offset = translationFor(point, scale, map, viewport);
    _transform.value = Matrix4.identity()
      ..translateByDouble(offset.dx, offset.dy, 0, 1)
      ..scaleByDouble(scale, scale, 1, 1);
  }

  void _tapMarker(MarkerGroup group, Size map, Size viewport) {
    if (group.ids.length == 1) {
      setState(
        () => _selected = widget.destinations.firstWhere(
          (destination) => destination.id == group.ids.single,
        ),
      );
      return;
    }
    final points = [
      for (final id in group.ids)
        projectPoint(DestinationCoordinates.of(id)!, map),
    ];
    final center = points.reduce((a, b) => a + b) / points.length.toDouble();
    // Always zoom in by at least half again, so a tap visibly does something.
    final scale = math.max(
      scaleToFit(points, viewport, _maxScale),
      math.min(_transform.value.getMaxScaleOnAxis() * 1.5, _maxScale),
    );
    _moveTo(center, scale, map, viewport);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final selected = _selected;
    return Scaffold(
      appBar: AppBar(title: Text(strings.sitesMapTitle)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final viewport = constraints.biggest;
                  final width = math.max(viewport.width, viewport.height * 2);
                  final map = Size(width, width / 2);
                  if (_viewport != viewport) {
                    // First layout or rotation: start near the Mediterranean,
                    // where most of the places are.
                    _viewport = viewport;
                    _moveTo(
                      projectPoint(const GeoPoint(35, 30), map),
                      1,
                      map,
                      viewport,
                    );
                  }
                  return ClipRect(
                    child: Stack(
                      children: [
                        InteractiveViewer(
                          transformationController: _transform,
                          constrained: false,
                          minScale: 1,
                          maxScale: _maxScale,
                          child: CustomPaint(
                            size: map,
                            painter: _WorldPainter(
                              land: _land,
                              seaColor: Color.alphaBlend(
                                colors.primary.withValues(alpha: 0.16),
                                colors.surface,
                              ),
                              landColor: colors.surface,
                              lineColor: colors.outline,
                              transform: _transform,
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: ListenableBuilder(
                            listenable: _transform,
                            builder: (context, _) =>
                                _buildMarkers(map, viewport),
                          ),
                        ),
                        PositionedDirectional(
                          start: 8,
                          bottom: 4,
                          child: Text(
                            strings.sitesMapCredit,
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            if (selected == null)
              Padding(
                padding: const EdgeInsets.all(18),
                child: Text(strings.sitesMapHint, textAlign: TextAlign.center),
              )
            else
              ListTile(
                key: const Key('sites-map-selected'),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                leading: Icon(selected.icon, color: selected.accent),
                title: Text(selected.name),
                subtitle: Text(
                  strings.destinationLocation(
                    selected.location,
                    selected.country,
                  ),
                ),
                trailing: FilledButton(
                  key: const Key('sites-map-open'),
                  onPressed: () => widget.onOpen(selected),
                  child: Text(strings.explore),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Markers sit above the map instead of inside it, so they keep the same
  /// size at every zoom.
  Widget _buildMarkers(Size map, Size viewport) {
    final positions = {
      for (final destination in widget.destinations)
        if (DestinationCoordinates.of(destination.id) case final point?)
          destination.id: MatrixUtils.transformPoint(
            _transform.value,
            projectPoint(point, map),
          ),
    };
    const size = 48.0;
    return Stack(
      children: [
        for (final group in groupMarkers(positions))
          Positioned(
            left: group.center.dx - size / 2,
            top: group.center.dy - size / 2,
            width: size,
            height: size,
            child: _Marker(
              key: Key('marker-${group.ids.join('+')}'),
              label: group.ids.length == 1
                  ? widget.destinations
                        .firstWhere((item) => item.id == group.ids.single)
                        .name
                  : AppLocalizations.of(context)
                        .destinationResultCount(group.ids.length),
              count: group.ids.length,
              selected: group.ids.contains(_selected?.id),
              onTap: () => _tapMarker(group, map, viewport),
            ),
          ),
      ],
    );
  }
}

class _Marker extends StatelessWidget {
  const _Marker({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color = selected ? colors.tertiary : colors.primary;
    return IconButton(
      tooltip: label,
      padding: EdgeInsets.zero,
      onPressed: onTap,
      icon: count == 1
          ? Icon(Icons.location_on_rounded, size: 36, color: color)
          : CircleAvatar(
              radius: 16,
              backgroundColor: color,
              foregroundColor: colors.onPrimary,
              child: Text('$count'),
            ),
    );
  }
}

class _WorldPainter extends CustomPainter {
  _WorldPainter({
    required this.land,
    required this.seaColor,
    required this.landColor,
    required this.lineColor,
    required this.transform,
  }) : super(repaint: transform);

  /// Coastline rings as longitude, latitude, longitude, latitude, ...
  final List<List<double>> land;
  final Color seaColor;
  final Color landColor;
  final Color lineColor;
  final TransformationController transform;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      // Land that crosses the date line continues past the map's edge.
      ..clipRect(Offset.zero & size)
      ..drawRect(Offset.zero & size, Paint()..color = seaColor);
    final path = Path()..fillType = PathFillType.evenOdd;
    for (final ring in land) {
      path.addPolygon([
        for (var i = 0; i + 1 < ring.length; i += 2)
          projectPoint(GeoPoint(ring[i + 1], ring[i]), size),
      ], true);
    }
    canvas
      ..drawPath(path, Paint()..color = landColor)
      ..drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..color = lineColor
          // Keeps the coastline one pixel wide at every zoom.
          ..strokeWidth = 1 / transform.value.getMaxScaleOnAxis(),
      );
  }

  @override
  bool shouldRepaint(_WorldPainter oldDelegate) =>
      oldDelegate.land != land ||
      oldDelegate.seaColor != seaColor ||
      oldDelegate.landColor != landColor ||
      oldDelegate.lineColor != lineColor;
}
