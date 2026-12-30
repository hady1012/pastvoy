import 'dart:math' as math;

import '../../discover/data/destination_coordinates.dart';

/// Straight-line distance over the globe in kilometres (haversine formula).
double distanceKm(GeoPoint a, GeoPoint b) {
  const earthRadiusKm = 6371.0;
  double radians(double degrees) => degrees * math.pi / 180;
  final latitude = radians(b.latitude - a.latitude);
  final longitude = radians(b.longitude - a.longitude);
  final h =
      math.pow(math.sin(latitude / 2), 2) +
      math.cos(radians(a.latitude)) *
          math.cos(radians(b.latitude)) *
          math.pow(math.sin(longitude / 2), 2);
  return 2 * earthRadiusKm * math.asin(math.min(1, math.sqrt(h)));
}

/// Null when either place has no coordinates.
double? distanceBetween(String from, String to) {
  final a = DestinationCoordinates.of(from);
  final b = DestinationCoordinates.of(to);
  return a == null || b == null ? null : distanceKm(a, b);
}

/// The [count] places closest to [id], nearest first.
List<(String, double)> nearestPlaces(String id, {int count = 3}) {
  final others = [
    for (final other in DestinationCoordinates.destinationIds)
      if (other != id)
        if (distanceBetween(id, other) case final distance?) (other, distance),
  ]..sort((a, b) => a.$2.compareTo(b.$2));
  return others.take(count).toList();
}

double routeLength(List<String> stops) {
  var total = 0.0;
  for (var i = 1; i < stops.length; i++) {
    total += distanceBetween(stops[i - 1], stops[i]) ?? 0;
  }
  return total;
}

/// A shorter order that keeps the first stop: always go to the nearest place
/// left. It is not always the shortest possible route, so the original order
/// is returned when that one is already as short.
List<String> shorterOrder(List<String> stops) {
  if (stops.length < 3) return stops;
  final left = stops.skip(1).toList();
  final route = [stops.first];
  while (left.isNotEmpty) {
    final next = left.reduce(
      (a, b) =>
          (distanceBetween(route.last, a) ?? double.infinity) <=
              (distanceBetween(route.last, b) ?? double.infinity)
          ? a
          : b,
    );
    route.add(next);
    left.remove(next);
  }
  return routeLength(route) < routeLength(stops) ? route : stops;
}

/// A Google Maps link through all [stops]; null with fewer than two.
Uri? tripMapUri(List<String> stops) {
  final points = [
    for (final id in stops)
      if (DestinationCoordinates.of(id) case final point?)
        '${point.latitude},${point.longitude}',
  ];
  if (points.length < 2) return null;
  return Uri.https('www.google.com', '/maps/dir/', {
    'api': '1',
    'origin': points.first,
    'destination': points.last,
    if (points.length > 2)
      'waypoints': points.sublist(1, points.length - 1).join('|'),
  });
}
