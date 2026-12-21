import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/core/media/network_media.dart';
import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';
import 'package:flutter_mobile/features/discover/domain/destination.dart';
import 'package:flutter_mobile/features/discover/presentation/destination_details_screen.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';

import 'support/reveal.dart';

Destination _byId(String id) => LocalDestinationRepository.instance.destinations
    .firstWhere((destination) => destination.id == id);

Future<void> _pumpDetails(WidgetTester tester, Destination destination) async {
  await tester.binding.setSurfaceSize(const Size(430, 932));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: DestinationDetailsScreen(destination: destination),
    ),
  );
  await tester.pumpAndSettle();
}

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

  testWidgets('details offer the 360° video and show the link if needed', (
    tester,
  ) async {
    final petra = _byId('great-wall');
    await _pumpDetails(tester, petra);

    final button = find.byKey(const Key('watch-360-video'));
    await reveal(tester, button);
    expect(find.text('Step inside in 360°'), findsOneWidget);
    expect(find.textContaining('AirPano VR'), findsOneWidget);

    final opened = <String>[];
    var canOpen = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      ExternalLinkLauncher.channel,
      (call) async {
        opened.add((call.arguments as Map)['url'] as String);
        return canOpen;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        ExternalLinkLauncher.channel,
        null,
      ),
    );

    // When no app can play it, the link is shown so it can still be found.
    await tester.tap(button);
    await tester.pumpAndSettle();
    final link = petra.video360!.watchUri.toString();
    expect(opened, [link]);
    expect(find.textContaining(link), findsOneWidget);

    // When YouTube opens it, the app shows nothing extra.
    canOpen = true;
    ScaffoldMessenger.of(tester.element(button)).removeCurrentSnackBar();
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(opened, [link, link]);
    expect(find.textContaining(link), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('places without a 360° video hide the video card', (
    tester,
  ) async {
    await _pumpDetails(tester, _byId('caesarea-demo'));
    expect(find.byKey(const Key('watch-360-video')), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
