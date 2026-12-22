/// Where each destination is on the map, for directions and sharing.
class GeoPoint {
  const GeoPoint(this.latitude, this.longitude);

  final double latitude;
  final double longitude;

  String get _query => '$latitude,$longitude';

  /// Google Maps directions from the user's location to this point. Opens
  /// the Maps app when it is installed, otherwise the browser.
  Uri get directionsUri => Uri.https('www.google.com', '/maps/dir/', {
    'api': '1',
    'destination': _query,
  });

  /// A link that shows this point on the map.
  Uri get mapUri => Uri.https('www.google.com', '/maps/search/', {
    'api': '1',
    'query': _query,
  });
}

abstract final class DestinationCoordinates {
  static const _points = {
    'caesarea-demo': GeoPoint(32.4996, 34.8917),
    'petra-demo': GeoPoint(30.3285, 35.4444),
    'colosseum-demo': GeoPoint(41.8902, 12.4922),
    'jerusalem-demo': GeoPoint(31.7767, 35.2345),
    'giza-pyramids': GeoPoint(29.9792, 31.1342),
    'jerash-ruins': GeoPoint(32.2747, 35.8910),
    'acropolis-athens': GeoPoint(37.9715, 23.7257),
    'pompeii-ruins': GeoPoint(40.7462, 14.4989),
    'stonehenge': GeoPoint(51.1789, -1.8262),
    'machu-picchu': GeoPoint(-13.1631, -72.5450),
    'angkor-wat': GeoPoint(13.4125, 103.8670),
    'great-wall': GeoPoint(40.4319, 116.5704),
  };

  static Iterable<String> get destinationIds => _points.keys;

  static GeoPoint? of(String destinationId) => _points[destinationId];
}
