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
}
