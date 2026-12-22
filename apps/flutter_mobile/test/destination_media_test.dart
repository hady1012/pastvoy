import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/core/media/network_media.dart';
import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';

void main() {
  test('catalogue covers Europe, the Middle East and world icons', () {
    final repository = LocalDestinationRepository.instance;
    expect(repository.destinations, hasLength(12));
    expect(
      repository.countries,
      containsAll([
        'Egypt',
        'Greece',
        'Italy',
        'Jordan',
        'United Kingdom',
        'Peru',
        'Cambodia',
        'China',
      ]),
    );
    final ids = repository.destinations.map((d) => d.id).toSet();
    expect(ids, hasLength(repository.destinations.length));
  });

  test('every destination credits an openly licensed photo', () {
    for (final destination
        in LocalDestinationRepository.instance.destinations) {
      final photo = destination.photo;
      expect(photo, isNotNull, reason: destination.id);
      expect(photo!.author, isNotEmpty);
      expect(photo.license, startsWith('CC BY'));
      expect(photo.imageUri.host, 'commons.wikimedia.org');
      expect(photo.imageUri.queryParameters['width'], '1280');
      expect(photo.credit, contains('Wikimedia Commons'));
    }
  });

  test('360° videos point at YouTube watch pages', () {
    final withVideo = LocalDestinationRepository.instance.destinations
        .where((destination) => destination.video360 != null)
        .toList();
    expect(withVideo.length, greaterThanOrEqualTo(1));
    for (final destination in withVideo) {
      final uri = destination.video360!.watchUri;
      expect(uri.scheme, 'https');
      expect(uri.host, 'www.youtube.com');
      expect(uri.queryParameters['v'], hasLength(11));
    }
  });

  test('photos stay off during widget tests', () {
    expect(NetworkMedia.enabled, isFalse);
  });
}
