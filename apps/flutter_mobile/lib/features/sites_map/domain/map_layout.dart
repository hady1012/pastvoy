import 'dart:ui';

import '../../discover/data/destination_coordinates.dart';

/// Converts a coordinate to a position on a world map of [size].
///
/// Longitude runs from -180 (left edge) to 180 (right edge) and latitude from
/// 90 (top) to -90 (bottom), so each one becomes a fraction of the map's
/// width or height.
Offset projectPoint(GeoPoint point, Size size) => Offset(
  (point.longitude + 180) / 360 * size.width,
  (90 - point.latitude) / 180 * size.height,
);
