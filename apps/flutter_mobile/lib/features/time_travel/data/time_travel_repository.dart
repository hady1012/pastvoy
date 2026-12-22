import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../discover/domain/destination.dart';

/// One historical period of a place: label, narration and, once generated,
/// an AI-reconstructed 360° panorama.
class TimeTravelPeriod {
  const TimeTravelPeriod({
    required this.id,
    required this.labels,
    required this.narration,
    this.imageAsset,
    this.model,
    this.historicImage,
    this.recordings = const {},
  });

  final String id;
  final Map<String, String> labels;
  final Map<String, List<String>> narration;

  /// Bundled panorama, or null until tool/generate_time_travel_panoramas.mjs
  /// has been run for this period.
  final String? imageAsset;
  final String? model;

  /// A real historical artwork, model or old photo of the place in (or
  /// close to) this period, from Wikimedia Commons.
  final DestinationPhoto? historicImage;

  /// Recorded narration per language: one entry per line, with the text it
  /// was recorded from (null where a line has no recording).
  final Map<String, List<NarrationRecording?>> recordings;

  /// The bundled recording of line [index] in [languageCode], if it matches
  /// the current text; otherwise the phone's voice reads the line.
  String? recordingFor(String languageCode, int index) {
    // Same fallback as lines(): English when this language has no text.
    var language = narrationLanguage(languageCode);
    if (narration[language] == null) language = 'en';
    final clips = recordings[language];
    final lines = narration[language];
    if (clips == null || lines == null) return null;
    if (index < 0 || index >= clips.length || index >= lines.length) {
      return null;
    }
    final clip = clips[index];
    return clip != null && clip.text == lines[index] ? clip.asset : null;
  }

  /// Narration is written in English, Hebrew, Arabic and French; the app's
  /// other languages use English.
  static const narrationLanguages = {
    'en',
    'he',
    'ar',
    'fr',
    'es',
    'de',
    'it',
    'pt',
  };

  /// Each narration language, named in its own language.
  static const languageNames = {
    'he': 'עברית',
    'en': 'English',
    'ar': 'العربية',
    'fr': 'Français',
    'es': 'Español',
    'de': 'Deutsch',
    'it': 'Italiano',
    'pt': 'Português',
  };

  static String narrationLanguage(String languageCode) =>
      narrationLanguages.contains(languageCode) ? languageCode : 'en';

  String label(String languageCode) =>
      labels[narrationLanguage(languageCode)] ?? labels['en'] ?? id;

  List<String> lines(String languageCode) =>
      narration[narrationLanguage(languageCode)] ?? narration['en'] ?? const [];
}

/// How a real panorama is shown: a full 360°×180° sphere, a full 360° ring
/// you can turn around in, or a wide panorama you pan across.
enum PanoramaMode { sphere, ring, pan }

/// A real panorama photograph from Wikimedia Commons, loaded at run time.
/// A bundled recording of one narration line.
class NarrationRecording {
  const NarrationRecording({required this.asset, required this.text});

  final String asset;
  final String text;
}

class RealPanorama {
  const RealPanorama({
    required this.commonsFile,
    required this.author,
    required this.license,
    required this.mode,
  });

  final String commonsFile;
  final String author;
  final String license;
  final PanoramaMode mode;

  bool get isFull360 => mode != PanoramaMode.pan;

  Uri get imageUri => Uri.https(
    'commons.wikimedia.org',
    '/wiki/Special:FilePath/$commonsFile',
    {'width': '3840'},
  );

  String get credit => '$author · $license · Wikimedia Commons';
}

class TimeTravelPlace {
  const TimeTravelPlace({
    required this.destinationId,
    required this.periods,
    this.panorama,
  });

  final String destinationId;
  final List<TimeTravelPeriod> periods;
  final RealPanorama? panorama;
}

class TimeTravelRepository {
  TimeTravelRepository({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  final AssetBundle _bundle;

  static const contentAsset = 'assets/time_travel/time_travel.json';
  Map<String, dynamic> _recordings = const {};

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
    _recordings = (generated['narration'] as Map<String, dynamic>? ?? const {});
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
    final panorama = json['panorama'] as Map<String, dynamic>?;
    return TimeTravelPlace(
      destinationId: destinationId,
      panorama: panorama == null
          ? null
          : RealPanorama(
              commonsFile: panorama['commonsFile'] as String,
              author: panorama['author'] as String,
              license: panorama['license'] as String,
              mode: PanoramaMode.values.byName(panorama['mode'] as String),
            ),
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
    final recorded =
        _recordings['$destinationId--$id'] as Map<String, dynamic>? ?? const {};
    final historic = json['historicImage'] as Map<String, dynamic>?;
    return TimeTravelPeriod(
      id: id,
      historicImage: historic == null
          ? null
          : DestinationPhoto(
              commonsFile: historic['commonsFile'] as String,
              author: historic['author'] as String,
              license: historic['license'] as String,
            ),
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
      recordings: {
        for (final entry in recorded.entries)
          entry.key: [
            for (final clip in entry.value as List<dynamic>)
              clip is Map<String, dynamic>
                  ? NarrationRecording(
                      asset: 'assets/time_travel/${clip['file'] as String}',
                      text: clip['text'] as String,
                    )
                  : null,
          ],
      },
    );
  }
}

/// What happened to one narrated sentence.
enum NarrationOutcome {
  spoken,

  /// The phone has no voice for this language (it can be installed).
  missingLanguage,

  /// No speech engine here (tests, desktop) or it failed.
  unavailable,
  stopped,
}

/// Speaks narration with the phone's own text-to-speech voice (Android).
/// Elsewhere, and in tests, [speak] returns at once and the film simply
/// shows the subtitles for a reading-length pause.
class NarrationVoice {
  const NarrationVoice();

  static const channel = MethodChannel('pastvoy/narration');

  /// [rate] 1.0 is the normal speed; 0.75 is slower, 1.25 faster.
  Future<NarrationOutcome> speak(
    String text,
    String languageCode, {
    double rate = 1.0,
    String? recording,
  }) async {
    if (recording != null) {
      final played = await _play(recording, rate);
      if (played != null) return played;
    }
    try {
      final status = await channel.invokeMethod<Object?>('speak', {
        'text': text,
        'language': languageCode,
        'rate': rate,
      });
      return switch (status) {
        'done' || true => NarrationOutcome.spoken,
        'missing_language' => NarrationOutcome.missingLanguage,
        'stopped' => NarrationOutcome.stopped,
        _ => NarrationOutcome.unavailable,
      };
    } on MissingPluginException {
      return NarrationOutcome.unavailable;
    } on PlatformException {
      return NarrationOutcome.unavailable;
    }
  }

  /// Plays a bundled recording. Returns null when it could not be played,
  /// so the phone's own voice reads the line instead.
  Future<NarrationOutcome?> _play(String asset, double rate) async {
    try {
      final data = await rootBundle.load(asset);
      final status = await channel.invokeMethod<Object?>('playRecording', {
        'bytes': data.buffer.asUint8List(
          data.offsetInBytes,
          data.lengthInBytes,
        ),
        'rate': rate,
      });
      return switch (status) {
        'done' => NarrationOutcome.spoken,
        'stopped' => NarrationOutcome.stopped,
        _ => null,
      };
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    } on FlutterError {
      return null;
    }
  }

  /// Opens the phone's screen for downloading text-to-speech voices.
  Future<bool> openVoiceInstaller() async {
    try {
      return await channel.invokeMethod<bool>('installVoice') ?? false;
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
