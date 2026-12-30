import 'dart:math' as math;

import '../../discover/data/destination_coordinates.dart';

/// Distance between two points in kilometres, in a straight line over the
/// globe.
///
/// This is the haversine formula. The normal distance formula is for a flat
/// surface; this one takes into account that the Earth is a sphere.
double distanceKm(GeoPoint a, GeoPoint b) {
  const earthRadiusKm = 6371.0;
  final latitudeA = _radians(a.latitude);
  final latitudeB = _radians(b.latitude);
  final sinLatitude = math.sin((latitudeB - latitudeA) / 2);
  final sinLongitude = math.sin(_radians(b.longitude - a.longitude) / 2);
  final h =
      sinLatitude * sinLatitude +
      math.cos(latitudeA) * math.cos(latitudeB) * sinLongitude * sinLongitude;
  return 2 * earthRadiusKm * math.asin(math.sqrt(h));
}

/// Dart's sin and cos expect radians, but coordinates are in degrees.
double _radians(double degrees) => degrees * math.pi / 180;

/// Distance between two places, or null when one has no coordinates.
double? distanceBetween(String fromId, String toId) {
  final from = DestinationCoordinates.of(fromId);
  final to = DestinationCoordinates.of(toId);
  if (from == null || to == null) return null;
  return distanceKm(from, to);
}

/// The [count] places closest to [id], each with its distance, nearest first.
List<(String, double)> nearestPlaces(String id, {int count = 3}) {
  final others = <(String, double)>[];
  for (final otherId in DestinationCoordinates.destinationIds) {
    final distance = distanceBetween(id, otherId);
    if (otherId != id && distance != null) others.add((otherId, distance));
  }
  // $2 is the second value of the pair: the distance.
  others.sort((a, b) => a.$2.compareTo(b.$2));
  return others.take(count).toList();
}

/// The length of a trip: the distances between neighbouring stops, added up.
double routeLength(List<String> stops) {
  var total = 0.0;
  for (var i = 1; i < stops.length; i++) {
    total += distanceBetween(stops[i - 1], stops[i]) ?? 0;
  }
  return total;
}

/// A Google Maps link from the first stop to the last one, through the stops
/// in between. Null with fewer than two stops, because that is not a route.
Uri? tripMapUri(List<String> stops) {
  final points = <String>[];
  for (final id in stops) {
    final point = DestinationCoordinates.of(id);
    if (point != null) points.add('${point.latitude},${point.longitude}');
  }
  if (points.length < 2) return null;
  final between = points.sublist(1, points.length - 1);
  return Uri.https('www.google.com', '/maps/dir/', {
    'api': '1',
    'origin': points.first,
    'destination': points.last,
    if (between.isNotEmpty) 'waypoints': between.join('|'),
  });
}
