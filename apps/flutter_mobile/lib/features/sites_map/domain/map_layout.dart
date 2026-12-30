import 'dart:math' as math;
import 'dart:ui';

import '../../discover/data/destination_coordinates.dart';

/// Places a coordinate on a world map of [size]. Longitude and latitude map
/// straight to x and y (equirectangular projection).
Offset projectPoint(GeoPoint point, Size size) => Offset(
  (point.longitude + 180) / 360 * size.width,
  (90 - point.latitude) / 180 * size.height,
);

/// Destinations drawn as one marker because they are close on screen.
class MarkerGroup {
  MarkerGroup(String id, Offset position)
    : ids = [id],
      _positions = [position];

  final List<String> ids;
  final List<Offset> _positions;

  Offset get center =>
      _positions.reduce((a, b) => a + b) / _positions.length.toDouble();
}

/// Groups markers whose screen positions are closer than [distance], so that
/// neighbours such as Petra and Jerash do not cover each other.
List<MarkerGroup> groupMarkers(
  Map<String, Offset> positions, {
  double distance = 44,
}) {
  final groups = <MarkerGroup>[];
  for (final MapEntry(key: id, value: position) in positions.entries) {
    final near = groups.where(
      (group) => (group.center - position).distance < distance,
    );
    if (near.isEmpty) {
      groups.add(MarkerGroup(id, position));
    } else {
      near.first
        ..ids.add(id)
        .._positions.add(position);
    }
  }
  return groups;
}

/// The zoom that spreads [points] (in unzoomed map units) over about half of
/// the [viewport], limited to [maxScale].
double scaleToFit(Iterable<Offset> points, Size viewport, double maxScale) {
  final xs = points.map((point) => point.dx);
  final ys = points.map((point) => point.dy);
  final width = xs.reduce(math.max) - xs.reduce(math.min);
  final height = ys.reduce(math.max) - ys.reduce(math.min);
  final scale = math.min(
    width == 0 ? maxScale : viewport.width / 2 / width,
    height == 0 ? maxScale : viewport.height / 2 / height,
  );
  return scale.clamp(1, maxScale);
}

/// The translation that centres [point] without showing past the map's edge.
Offset translationFor(Offset point, double scale, Size map, Size viewport) =>
    Offset(
      (viewport.width / 2 - point.dx * scale).clamp(
        math.min(0, viewport.width - map.width * scale),
        0,
      ),
      (viewport.height / 2 - point.dy * scale).clamp(
        math.min(0, viewport.height - map.height * scale),
        0,
      ),
    );
