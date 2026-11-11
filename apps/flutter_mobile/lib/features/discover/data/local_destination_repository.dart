import 'package:flutter/material.dart';

import '../domain/destination.dart';

class LocalDestinationRepository {
  const LocalDestinationRepository._();

  static const instance = LocalDestinationRepository._();

  List<Destination> get destinations => _destinations;

  List<Destination> get featured =>
      _destinations.where((destination) => destination.featured).toList();

  List<String> get countries {
    final values = _destinations
        .map((destination) => destination.country)
        .toSet();
    return values.toList()..sort();
  }

  List<Destination> search({
    String query = '',
    DestinationCategory? category,
    String? country,
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    return _destinations.where((destination) {
      final matchesQuery =
          normalizedQuery.isEmpty ||
          destination.name.toLowerCase().contains(normalizedQuery) ||
          destination.location.toLowerCase().contains(normalizedQuery);
      final matchesCategory =
          category == null || destination.category == category;
      final matchesCountry = country == null || destination.country == country;
      return matchesQuery && matchesCategory && matchesCountry;
    }).toList();
  }
}

const _demoDisclosure =
    'This demonstration profile is for product testing. Its historical narrative has not been source-mapped or approved for release.';

const _destinations = <Destination>[
  Destination(
    id: 'caesarea-demo',
    name: 'Caesarea',
    location: 'Mediterranean coast',
    country: 'Israel',
    period: 'Roman and Byzantine periods',
    summary: 'A demonstration destination for the PastVoy coastal journey.',
    description: _demoDisclosure,
    category: DestinationCategory.archaeology,
    icon: Icons.waves_rounded,
    accent: Color(0xFF2F6F73),
    experiences: ['Site overview', 'Take Me Back preview'],
    featured: true,
  ),
  Destination(
    id: 'petra-demo',
    name: 'Petra',
    location: 'Ma\'an Governorate',
    country: 'Jordan',
    period: 'Nabataean period',
    summary: 'A demonstration destination for a rock-cut city journey.',
    description: _demoDisclosure,
    category: DestinationCategory.ancientCities,
    icon: Icons.landscape_rounded,
    accent: Color(0xFFA15D43),
    experiences: ['Site overview', 'Take Me Back preview'],
    featured: true,
  ),
  Destination(
    id: 'colosseum-demo',
    name: 'Colosseum',
    location: 'Rome',
    country: 'Italy',
    period: 'Roman Imperial period',
    summary: 'A demonstration destination for an architectural journey.',
    description: _demoDisclosure,
    category: DestinationCategory.architecture,
    icon: Icons.account_balance_rounded,
    accent: Color(0xFF8D673E),
    experiences: ['Site overview', 'Take Me Back preview'],
    featured: true,
  ),
  Destination(
    id: 'jerusalem-demo',
    name: 'Old City of Jerusalem',
    location: 'Jerusalem',
    country: 'Israel',
    period: 'Multiple historical periods',
    summary: 'A demonstration destination for a layered urban journey.',
    description: _demoDisclosure,
    category: DestinationCategory.ancientCities,
    icon: Icons.location_city_rounded,
    accent: Color(0xFF65724F),
    experiences: ['Site overview', 'Take Me Back preview'],
  ),
];
