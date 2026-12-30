import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_mobile/features/discover/data/destination_coordinates.dart';
import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';
import 'package:flutter_mobile/features/discover/presentation/destination_details_screen.dart';
import 'package:flutter_mobile/features/discover/presentation/discover_screen.dart';
import 'package:flutter_mobile/features/sites_map/domain/map_layout.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('coordinates land in the right place on the map', () {
    const map = Size(360, 180);
    expect(projectPoint(const GeoPoint(0, 0), map), const Offset(180, 90));
    expect(projectPoint(const GeoPoint(90, -180), map), Offset.zero);
    expect(projectPoint(const GeoPoint(-90, 180), map), const Offset(360, 180));
  });

  test('the bundled coastline is valid', () {
    final json = jsonDecode(
      File('assets/map/world_land.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final rings = json['rings'] as List<dynamic>;
    expect(rings, isNotEmpty);
    for (final ring in rings.cast<List<dynamic>>()) {
      expect(ring.length.isEven, isTrue);
      expect(ring.length, greaterThanOrEqualTo(6));
      // A jump across the date line would draw a line over the whole map.
      final outline = ring.cast<num>();
      for (var i = 2; i < outline.length; i += 2) {
        final onPole = outline[i + 1] <= -89.9;
        expect(
          onPole || (outline[i] - outline[i - 2]).abs() < 180,
          isTrue,
          reason: 'jump at ${outline[i]}, ${outline[i + 1]}',
        );
      }
    }
  });

  testWidgets('a name or a marker selects a place, which can be opened', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(430, 932));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: DiscoverScreen(repository: LocalDestinationRepository.instance),
      ),
    );
    await tester.tap(find.byKey(const Key('open-sites-map')));
    await tester.pumpAndSettle();
    final selected = find.byKey(const Key('sites-map-selected'));
    expect(selected, findsNothing);

    // Tapping a name moves the map there, so the marker is in the middle.
    final petraName = find.byKey(const Key('map-name-petra-demo'));
    await tester.ensureVisible(petraName);
    await tester.pumpAndSettle();
    await tester.tap(petraName);
    await tester.pumpAndSettle();
    expect(selected, findsOneWidget);
    final petra = tester.getRect(find.byKey(const Key('marker-petra-demo')));
    expect(petra.bottomCenter.dx, closeTo(215, 2));

    // Jerusalem is close enough to be on the same part of the map.
    await tester.tap(find.byKey(const Key('marker-jerusalem-demo')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('sites-map-open')));
    await tester.pumpAndSettle();
    final page = tester.widget<DestinationDetailsScreen>(
      find.byType(DestinationDetailsScreen),
    );
    expect(page.destination.id, 'jerusalem-demo');
    expect(tester.takeException(), isNull);
  });
}
