import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mobile/core/media/network_media.dart';
import 'package:flutter_mobile/features/discover/data/destination_coordinates.dart';
import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';
import 'package:flutter_mobile/features/discover/presentation/destination_details_screen.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every destination has map coordinates', () {
    final destinations = LocalDestinationRepository.instance.destinations;
    for (final destination in destinations) {
      final point = DestinationCoordinates.of(destination.id);
      expect(point, isNotNull, reason: destination.id);
      expect(point!.latitude.abs(), lessThanOrEqualTo(90));
      expect(point.longitude.abs(), lessThanOrEqualTo(180));
      expect(point.directionsUri.scheme, 'https');
      expect(point.directionsUri.queryParameters['destination'], isNotEmpty);
    }
  });

  testWidgets('Get directions opens Google Maps for the place', (tester) async {
    final calls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      ExternalLinkLauncher.channel,
      (call) async {
        calls.add(call);
        return true;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        ExternalLinkLauncher.channel,
        null,
      ),
    );
    final petra = LocalDestinationRepository.instance.destinations.firstWhere(
      (destination) => destination.id == 'petra-demo',
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: DestinationDetailsScreen(destination: petra),
      ),
    );
    await tester.pumpAndSettle();

    final button = find.byKey(const Key('open-directions'));
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pump();

    final opened = calls.where((call) => call.method == 'openUrl').single;
    final url = Uri.parse((opened.arguments as Map)['url'] as String);
    expect(url.host, 'www.google.com');
    expect(url.queryParameters['destination'], '30.3285,35.4444');
  });

  testWidgets('Share sends the place name and a map link', (tester) async {
    final calls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      ExternalLinkLauncher.channel,
      (call) async {
        calls.add(call);
        return true;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        ExternalLinkLauncher.channel,
        null,
      ),
    );
    final petra = LocalDestinationRepository.instance.destinations.firstWhere(
      (destination) => destination.id == 'petra-demo',
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: DestinationDetailsScreen(destination: petra),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('share-destination')));
    await tester.pump();

    final share = calls.where((call) => call.method == 'share').single;
    final text = (share.arguments as Map)['text'] as String;
    expect(text, contains(petra.name));
    expect(text, contains('google.com/maps'));
  });
}
