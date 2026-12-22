import 'dart:convert';

import 'package:flutter/services.dart';

/// One historical period of a place: label, narration and, once generated,
/// an AI-reconstructed 360° panorama.
class TimeTravelPeriod {
  const TimeTravelPeriod({
    required this.id,
    required this.labels,
    required this.narration,
    this.imageAsset,
    this.model,
  });

  final String id;
  final Map<String, String> labels;
  final Map<String, List<String>> narration;

  /// Bundled panorama, or null until tool/generate_time_travel_panoramas.mjs
  /// has been run for this period.
  final String? imageAsset;
  final String? model;

  /// Narration is written in English, Hebrew, Arabic and French; the app's
  /// other languages use English.
  static const narrationLanguages = {'en', 'he', 'ar', 'fr'};

  static String narrationLanguage(String languageCode) =>
      narrationLanguages.contains(languageCode) ? languageCode : 'en';

  String label(String languageCode) =>
      labels[narrationLanguage(languageCode)] ?? labels['en'] ?? id;

  List<String> lines(String languageCode) =>
      narration[narrationLanguage(languageCode)] ?? narration['en'] ?? const [];
}

class TimeTravelPlace {
  const TimeTravelPlace({required this.destinationId, required this.periods});

  final String destinationId;
  final List<TimeTravelPeriod> periods;
}

class TimeTravelRepository {
  TimeTravelRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  static const contentAsset = 'assets/time_travel/time_travel.json';
  static const generatedAsset = 'assets/time_travel/generated.json';

  /// Destinations that have a time-travel film (kept in step with the JSON by
  /// a test, so screens can decide synchronously whether to offer it).
  static const supportedDestinations = {
    'caesarea-demo',
    'petra-demo',
    'colosseum-demo',
    'jerusalem-demo',
    'giza-pyramids',
    'jerash-ruins',
    'acropolis-athens',
    'pompeii-ruins',
    'stonehenge',
    'machu-picchu',
    'angkor-wat',
    'great-wall',
  };

  static bool supports(String destinationId) =>
      supportedDestinations.contains(destinationId);

  Future<List<TimeTravelPlace>> loadAll() async {
    final content = await _loadJson(contentAsset);
    final generated = await _loadJson(generatedAsset);
    final panoramas =
        (generated['panoramas'] as Map<String, dynamic>? ?? const {});
    return [
      for (final place in content['places'] as List<dynamic>)
        _place(place as Map<String, dynamic>, panoramas),
    ];
  }

  /// Reads and decodes on this isolate (loadString would hand files over
  /// 50 KB to a background isolate, which tests cannot wait for).
  Future<Map<String, dynamic>> _loadJson(String asset) async {
    final data = await _bundle.load(asset);
    return jsonDecode(utf8.decode(data.buffer.asUint8List()))
        as Map<String, dynamic>;
  }

  Future<TimeTravelPlace?> forDestination(String destinationId) async {
    for (final place in await loadAll()) {
      if (place.destinationId == destinationId) return place;
    }
    return null;
  }

  TimeTravelPlace _place(
    Map<String, dynamic> json,
    Map<String, dynamic> panoramas,
  ) {
    final destinationId = json['destinationId'] as String;
    return TimeTravelPlace(
      destinationId: destinationId,
      periods: [
        for (final raw in json['periods'] as List<dynamic>)
          _period(destinationId, raw as Map<String, dynamic>, panoramas),
      ],
    );
  }

  TimeTravelPeriod _period(
    String destinationId,
    Map<String, dynamic> json,
    Map<String, dynamic> panoramas,
  ) {
    final id = json['id'] as String;
    final image = panoramas['$destinationId--$id'] as Map<String, dynamic>?;
    return TimeTravelPeriod(
      id: id,
      labels: (json['label'] as Map<String, dynamic>).map(
        (key, value) => MapEntry(key, value as String),
      ),
      narration: (json['narration'] as Map<String, dynamic>).map(
        (key, value) =>
            MapEntry(key, [for (final line in value as List) line as String]),
      ),
      imageAsset: image == null
          ? null
          : 'assets/time_travel/${image['file'] as String}',
      model: image?['model'] as String?,
    );
  }
}

/// Speaks narration with the phone's own text-to-speech voice (Android).
/// Elsewhere, and in tests, [speak] returns false at once and the film
/// simply shows the subtitles for a reading-length pause.
class NarrationVoice {
  const NarrationVoice();

  static const channel = MethodChannel('pastvoy/narration');

  Future<bool> speak(String text, String languageCode) async {
    try {
      final done = await channel.invokeMethod<bool>('speak', {
        'text': text,
        'language': languageCode,
      });
      return done ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  Future<void> stop() async {
    try {
      await channel.invokeMethod<void>('stop');
    } on MissingPluginException {
      // No voice on this platform.
    } on PlatformException {
      // Nothing to stop.
    }
  }
}
