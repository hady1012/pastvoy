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

  test('close markers are grouped and far ones are not', () {
    final groups = groupMarkers({
      'a': const Offset(0, 0),
      'b': const Offset(10, 0),
      'c': const Offset(200, 0),
    });
    expect(groups.map((group) => group.ids), [
      ['a', 'b'],
      ['c'],
    ]);
  });

  test('every pair of places separates at the highest zoom', () {
    const map = Size(1000, 500);
    final groups = groupMarkers({
      for (final id in DestinationCoordinates.destinationIds)
        id: projectPoint(DestinationCoordinates.of(id)!, map) * 80,
    });
    expect(groups, hasLength(DestinationCoordinates.destinationIds.length));
  });

  test('moving the map never shows past its edge', () {
    const map = Size(1000, 500);
    const viewport = Size(400, 500);
    expect(translationFor(Offset.zero, 1, map, viewport), Offset.zero);
    expect(
      translationFor(const Offset(1000, 500), 1, map, viewport),
      const Offset(-600, 0),
    );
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

  testWidgets('Discover opens the map, a group zooms and a place opens', (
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

    final petra = find.byKey(const Key('marker-petra-demo'));
    final group = find.byWidgetPredicate((widget) {
      final key = widget.key;
      return key is ValueKey<String> &&
          key.value.startsWith('marker-') &&
          key.value.contains('petra-demo') &&
          key.value.contains('+');
    });
    expect(petra, findsNothing);
    for (var i = 0; i < 12 && petra.evaluate().isEmpty; i++) {
      await tester.tap(group.first);
      await tester.pumpAndSettle();
    }
    await tester.tap(petra);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('sites-map-selected')), findsOneWidget);
    expect(find.text('Petra'), findsOneWidget);

    await tester.tap(find.byKey(const Key('sites-map-open')));
    await tester.pumpAndSettle();
    expect(find.byType(DestinationDetailsScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
