// Renders key screens to PNG and prints them (base64) to the log so the
// design can be reviewed from CI. Runs only when PASTVOY_SHOTS=1.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/features/toolbox/presentation/trip_screen.dart';
import 'package:flutter_mobile/features/toolbox/presentation/toolbox_screen.dart';
import 'package:flutter_mobile/features/toolbox/presentation/packing_screen.dart';
import 'package:flutter_mobile/features/toolbox/presentation/compare_screen.dart';
import 'package:flutter_mobile/features/quiz/presentation/flashcards_screen.dart';
import 'package:flutter_mobile/features/my_data/my_data.dart';
import 'package:flutter_mobile/features/history/presentation/sites_timeline_screen.dart';
import 'package:flutter_mobile/features/discover/presentation/destination_details_screen.dart';
import 'package:flutter_mobile/core/storage/key_value_store.dart';
import 'package:flutter_mobile/app/tourguy_app.dart';
import 'package:flutter_mobile/features/discover/data/local_destination_repository.dart';
import 'package:flutter_mobile/core/theme/app_theme.dart';
import 'package:flutter_mobile/features/place_guide/presentation/place_guide_screen.dart';
import 'package:flutter_mobile/features/sites_map/presentation/sites_map_screen.dart';
import 'package:flutter_mobile/features/time_travel/presentation/time_travel_screen.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';

import 'support/test_auth.dart';

final _enabled = Platform.environment['PASTVOY_SHOTS'] == '1';

Future<void> _loadFonts() async {
  final root = Platform.environment['FLUTTER_ROOT'] ?? '';
  final fonts = Directory('$root/bin/cache/artifacts/material_fonts');
  final roboto = FontLoader('Roboto');
  for (final name in [
    'Roboto-Regular.ttf',
    'Roboto-Medium.ttf',
    'Roboto-Bold.ttf',
  ]) {
    final file = File('${fonts.path}/$name');
    if (file.existsSync()) {
      roboto.addFont(
        Future.value(ByteData.sublistView(file.readAsBytesSync())),
      );
    }
  }
  await roboto.load();
  final icons = File('${fonts.path}/MaterialIcons-Regular.otf');
  if (icons.existsSync()) {
    final loader = FontLoader('MaterialIcons')
      ..addFont(Future.value(ByteData.sublistView(icons.readAsBytesSync())));
    await loader.load();
  }
}

Future<void> _shot(WidgetTester tester, String name) async {
  final boundary = tester.renderObject(
    find.byKey(const Key('shot')),
  ) as RenderRepaintBoundary;
  final bytes = await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 1);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data!.buffer.asUint8List();
  });
  final encoded = base64Encode(bytes!);
  const chunk = 900;
  for (var i = 0; i < encoded.length; i += chunk) {
    // ignore: avoid_print
    print(
      'PASTVOY_SHOT $name ${encoded.substring(i, (i + chunk).clamp(0, encoded.length))}',
    );
  }
}

Widget _frame(Widget child) =>
    RepaintBoundary(key: const Key('shot'), child: child);

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 60)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUpAll(() async {
    if (_enabled) await _loadFonts();
  });

  testWidgets('snapshot: home, details, film, 360', (tester) async {
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_frame(TourGuyApp(authController: signedInAuth())));
    await _settle(tester);
    await _shot(tester, 'home');

    final scrollable = find.byType(Scrollable).first;
    await tester.drag(scrollable, const Offset(0, -520));
    await _settle(tester);
    await _shot(tester, 'home-cards');

    await tester.tap(find.text('Caesarea').first);
    await _settle(tester);
    await _shot(tester, 'details');

    final petra = LocalDestinationRepository.instance.destinations.firstWhere(
      (d) => d.id == 'petra-demo',
    );
    await tester.pumpWidget(
      _frame(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TimeTravelScreen(destination: petra),
        ),
      ),
    );
    await _settle(tester);
    await tester.pump(const Duration(seconds: 1));
    await _shot(tester, 'film');
    await tester.tap(find.byKey(const Key('time-travel-skip')));
    await _settle(tester);
    await _shot(tester, 'explore');
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 20));
  }, skip: !_enabled);

  testWidgets('snapshot: map, guide', (tester) async {
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final destinations = LocalDestinationRepository.instance.destinations;
    Widget app(Widget home) => _frame(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    );

    await tester.pumpWidget(
      app(SitesMapScreen(destinations: destinations, onOpen: (_) {})),
    );
    await _settle(tester);
    await _shot(tester, 'map');
    final group = find.byWidgetPredicate((widget) {
      final key = widget.key;
      return key is ValueKey<String> &&
          key.value.startsWith('marker-') &&
          key.value.contains('petra-demo+') | key.value.contains('+petra-demo');
    });
    if (group.evaluate().isNotEmpty) await tester.tap(group.first);
    await _settle(tester);
    await _shot(tester, 'map-zoomed');

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      app(
        PlaceGuideScreen(
          destination: destinations.firstWhere((d) => d.id == 'petra-demo'),
        ),
      ),
    );
    await _settle(tester);
    await tester.enterText(
      find.byKey(const Key('place-guide-input')),
      'Was there an earthquake?',
    );
    await tester.tap(find.byKey(const Key('place-guide-ask')));
    await _settle(tester);
    await _shot(tester, 'guide');

    final data = MyData(MemoryKeyValueStore());
    await data.trip.save(['colosseum-demo', 'pompeii-ruins', 'petra-demo']);
    await data.rate('petra-demo', 4);
    for (final (name, page) in <(String, Widget)>[
      ('toolbox', const ToolboxScreen()),
      ('timeline', const SitesTimelineScreen()),
      ('trip', TripScreen(data: data)),
      ('compare', const CompareScreen()),
      ('packing', PackingScreen(data: data)),
      ('flashcards', const FlashcardsScreen()),
    ]) {
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(MyDataScope(data: data, child: app(page)));
      await _settle(tester);
      await _shot(tester, name);
    }
    final petra = destinations.firstWhere((d) => d.id == 'petra-demo');
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      MyDataScope(
        data: data,
        child: app(DestinationDetailsScreen(destination: petra)),
      ),
    );
    await _settle(tester);
    await tester.ensureVisible(find.byKey(const Key('nearby-places')));
    await _settle(tester);
    await _shot(tester, 'details-end');
  }, skip: !_enabled);
}
