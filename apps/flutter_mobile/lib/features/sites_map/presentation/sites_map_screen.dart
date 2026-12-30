import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../l10n/app_localizations.dart';
import '../../discover/data/destination_coordinates.dart';
import '../../discover/domain/destination.dart';
import '../domain/map_layout.dart';

/// An offline world map with a marker for every place.
///
/// The user can drag and zoom the map, or tap a name below it to jump to that
/// place.
class SitesMapScreen extends StatefulWidget {
  const SitesMapScreen({
    required this.destinations,
    required this.onOpen,
    super.key,
  });

  final List<Destination> destinations;

  /// Called when the user opens the selected place.
  final ValueChanged<Destination> onOpen;

  @override
  State<SitesMapScreen> createState() => _SitesMapScreenState();
}

class _SitesMapScreenState extends State<SitesMapScreen> {
  static const _landAsset = 'assets/map/world_land.json';
  static const _startZoom = 4.0;
  static const _placeZoom = 16.0;
  static const _markerSize = 40.0;

  /// Holds the current zoom and position of the map.
  final _transform = TransformationController();

  /// Coastlines; empty until the file is loaded.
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

  /// Reads the coastlines. The markers work without them, so an error is only
  /// logged.
  Future<void> _loadLand() async {
    try {
      final data = await rootBundle.load(_landAsset);
      final json =
          jsonDecode(utf8.decode(data.buffer.asUint8List()))
              as Map<String, dynamic>;
      final land = [
        for (final ring in json['rings'] as List<dynamic>)
          [for (final value in ring as List) (value as num).toDouble()],
      ];
      // The user may have left the screen while the file was loading.
      if (mounted) setState(() => _land = land);
    } on Exception catch (error) {
      debugPrint('$_landAsset: $error');
    }
  }

  /// Moves the map so that [point] is in the middle of the [viewport].
  void _moveTo(Offset point, double zoom, Size viewport) {
    _transform.value = Matrix4.identity()
      ..translateByDouble(
        viewport.width / 2 - point.dx * zoom,
        viewport.height / 2 - point.dy * zoom,
        0,
        1,
      )
      ..scaleByDouble(zoom, zoom, 1, 1);
  }

  /// The map is twice as wide as it is high and always fills the screen.
  Size _mapSize(Size viewport) {
    final width = math.max(viewport.width, viewport.height * 2);
    return Size(width, width / 2);
  }

  void _select(Destination destination) {
    final viewport = _viewport;
    final point = DestinationCoordinates.of(destination.id);
    if (viewport != null && point != null) {
      _moveTo(projectPoint(point, _mapSize(viewport)), _placeZoom, viewport);
    }
    setState(() => _selected = destination);
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final selected = _selected;
    return Scaffold(
      appBar: AppBar(title: Text(strings.sitesMapTitle)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: LayoutBuilder(builder: _buildMap)),
            Text(
              strings.sitesMapCredit,
              style: Theme.of(context).textTheme.labelSmall,
            ),
            SizedBox(
              height: 64,
              child: ListView(
                key: const Key('sites-map-names'),
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  for (final destination in widget.destinations)
                    Padding(
                      padding: const EdgeInsets.all(4),
                      child: ChoiceChip(
                        key: Key('map-name-${destination.id}'),
                        label: Text(destination.name),
                        selected: destination.id == selected?.id,
                        onSelected: (_) => _select(destination),
                      ),
                    ),
                ],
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
                title: Text(selected.name),
                subtitle: Text(selected.country),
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

  Widget _buildMap(BuildContext context, BoxConstraints constraints) {
    final colors = Theme.of(context).colorScheme;
    final viewport = constraints.biggest;
    final map = _mapSize(viewport);
    if (_viewport == null) {
      // Start near the Mediterranean, where most of the places are.
      _moveTo(projectPoint(const GeoPoint(35, 30), map), _startZoom, viewport);
    }
    _viewport = viewport;
    return InteractiveViewer(
      transformationController: _transform,
      constrained: false,
      minScale: 1,
      maxScale: 40,
      child: SizedBox.fromSize(
        size: map,
        // Rebuilds the markers whenever the zoom changes.
        child: ListenableBuilder(
          listenable: _transform,
          builder: (context, coastline) {
            // The viewer enlarges everything in it. Dividing by the zoom
            // keeps the markers the same size on the screen.
            final size = _markerSize / _transform.value.getMaxScaleOnAxis();
            return Stack(
              children: [
                coastline!,
                for (final destination in widget.destinations)
                  if (DestinationCoordinates.of(destination.id)
                      case final point?)
                    _buildMarker(destination, projectPoint(point, map), size),
              ],
            );
          },
          child: CustomPaint(
            size: map,
            painter: _WorldPainter(
              land: _land,
              seaColor: colors.surfaceContainerHighest,
              landColor: colors.outlineVariant,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMarker(Destination destination, Offset position, double size) {
    final colors = Theme.of(context).colorScheme;
    final selected = destination.id == _selected?.id;
    return Positioned(
      left: position.dx - size / 2,
      // The tip of the pin, not its middle, points at the place.
      top: position.dy - size,
      child: Semantics(
        button: true,
        label: destination.name,
        child: GestureDetector(
          key: Key('marker-${destination.id}'),
          onTap: () => _select(destination),
          child: Icon(
            Icons.location_on_rounded,
            size: size,
            color: selected ? colors.error : colors.primary,
          ),
        ),
      ),
    );
  }
}

/// Draws the sea as a rectangle and the land on top of it.
class _WorldPainter extends CustomPainter {
  const _WorldPainter({
    required this.land,
    required this.seaColor,
    required this.landColor,
  });

  /// Each coastline is a flat list: longitude, latitude, longitude, ...
  final List<List<double>> land;
  final Color seaColor;
  final Color landColor;

  @override
  void paint(Canvas canvas, Size size) {
    // Some coastlines continue past the edge of the map; cut them off there.
    canvas.clipRect(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, Paint()..color = seaColor);
    // evenOdd leaves lakes, which are rings inside other rings, empty.
    final path = Path()..fillType = PathFillType.evenOdd;
    for (final ring in land) {
      path.addPolygon([
        for (var i = 0; i + 1 < ring.length; i += 2)
          projectPoint(GeoPoint(ring[i + 1], ring[i]), size),
      ], true);
    }
    canvas.drawPath(path, Paint()..color = landColor);
  }

  /// Repaint only when something that is drawn has changed.
  @override
  bool shouldRepaint(_WorldPainter oldDelegate) =>
      oldDelegate.land != land ||
      oldDelegate.seaColor != seaColor ||
      oldDelegate.landColor != landColor;
}
