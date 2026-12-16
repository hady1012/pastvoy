import 'package:flutter/material.dart';

enum DestinationCategory {
  ancientCities('Ancient cities'),
  architecture('Architecture'),
  archaeology('Archaeology');

  const DestinationCategory(this.label);
  final String label;
}

class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.country,
    required this.period,
    required this.summary,
    required this.description,
    required this.category,
    required this.icon,
    required this.accent,
    required this.experiences,
    this.featured = false,
    this.photo,
    this.video360,
  });

  final String id;
  final String name;
  final String location;
  final String country;
  final String period;
  final String summary;
  final String description;
  final DestinationCategory category;
  final IconData icon;
  final Color accent;
  final List<String> experiences;
  final bool featured;

  /// Openly licensed photograph shown on cards and the details header.
  /// When it is null or cannot load, the illustrated artwork is shown.
  final DestinationPhoto? photo;

  /// Immersive 360° video for this place, opened in the device's player.
  final Destination360Video? video360;
}

/// A Wikimedia Commons photograph with the attribution its licence requires.
class DestinationPhoto {
  const DestinationPhoto({
    required this.commonsFile,
    required this.author,
    required this.license,
  });

  /// File name on Wikimedia Commons, for example `Angkor_Wat.jpg`.
  final String commonsFile;
  final String author;
  final String license;

  /// Scaled copy served by Wikimedia (1280 px is a standard thumbnail step).
  Uri get imageUri => Uri.https(
    'commons.wikimedia.org',
    '/wiki/Special:FilePath/$commonsFile',
    {'width': '1280'},
  );

  /// Commons description page, which carries the full licence terms.
  Uri get sourceUri =>
      Uri.https('commons.wikimedia.org', '/wiki/File:$commonsFile');

  String get credit => '$author · $license · Wikimedia Commons';
}

/// A published 360° YouTube video (equirectangular, viewer-controlled).
class Destination360Video {
  const Destination360Video({required this.youtubeId, required this.channel});

  final String youtubeId;
  final String channel;

  Uri get watchUri =>
      Uri.https('www.youtube.com', '/watch', {'v': youtubeId});
}
