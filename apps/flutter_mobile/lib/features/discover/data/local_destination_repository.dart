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

const _siteTour = ['Site overview', 'Take Me Back preview'];
const _immersiveTour = [
  'Site overview',
  '360° video tour',
  'Take Me Back preview',
];

const _airPano = 'AirPano VR';

const _destinations = <Destination>[
  Destination(
    id: 'caesarea-demo',
    name: 'Caesarea',
    location: 'Mediterranean coast',
    country: 'Israel',
    period: 'Roman and Byzantine periods',
    summary:
        'Herod\'s harbour city, with a seaside theatre, hippodrome and aqueduct by the waves.',
    description: _demoDisclosure,
    category: DestinationCategory.archaeology,
    icon: Icons.waves_rounded,
    accent: Color(0xFF2F6F73),
    experiences: _siteTour,
    featured: true,
    photo: DestinationPhoto(
      commonsFile: 'Caesarea_maritima_(DerHexer)_2011-08-02_100.jpg',
      author: 'DerHexer',
      license: 'CC BY-SA 4.0',
    ),
  ),
  Destination(
    id: 'petra-demo',
    name: 'Petra',
    location: 'Ma\'an Governorate',
    country: 'Jordan',
    period: 'Nabataean period',
    summary:
        'The rose-red Nabataean city carved into desert cliffs, reached through the narrow Siq.',
    description: _demoDisclosure,
    category: DestinationCategory.ancientCities,
    icon: Icons.landscape_rounded,
    accent: Color(0xFFA15D43),
    experiences: _immersiveTour,
    featured: true,
    photo: DestinationPhoto(
      commonsFile: 'Petra_Jordan_BW_43.JPG',
      author: 'Berthold Werner',
      license: 'CC BY-SA 3.0',
    ),
    video360: Destination360Video(youtubeId: 'z3zoJNF0EpI', channel: _airPano),
  ),
  Destination(
    id: 'colosseum-demo',
    name: 'Colosseum',
    location: 'Rome',
    country: 'Italy',
    period: 'Roman Imperial period',
    summary:
        'The great Flavian amphitheatre where crowds once gathered for games and spectacles.',
    description: _demoDisclosure,
    category: DestinationCategory.architecture,
    icon: Icons.account_balance_rounded,
    accent: Color(0xFF8D673E),
    experiences: _siteTour,
    featured: true,
    photo: DestinationPhoto(
      commonsFile: 'Colosseum_in_Rome,_Italy_-_April_2007.jpg',
      author: 'Diliff',
      license: 'CC BY-SA 2.5',
    ),
  ),
  Destination(
    id: 'jerusalem-demo',
    name: 'Old City of Jerusalem',
    location: 'Jerusalem',
    country: 'Israel',
    period: 'Multiple historical periods',
    summary:
        'Walled lanes holding sacred sites of Judaism, Christianity and Islam, layered over millennia.',
    description: _demoDisclosure,
    category: DestinationCategory.ancientCities,
    icon: Icons.location_city_rounded,
    accent: Color(0xFF65724F),
    experiences: _immersiveTour,
    photo: DestinationPhoto(
      commonsFile: 'Jerusalem_Dome_of_the_rock_BW_14.JPG',
      author: 'Berthold Werner',
      license: 'CC BY-SA 3.0',
    ),
    video360: Destination360Video(youtubeId: 'dtpvkWgTXGM', channel: _airPano),
  ),
  Destination(
    id: 'giza-pyramids',
    name: 'Pyramids of Giza',
    location: 'Giza Plateau',
    country: 'Egypt',
    period: 'Old Kingdom of Egypt',
    summary:
        'The last standing wonder of the ancient world, guarded by the Great Sphinx.',
    description: _demoDisclosure,
    category: DestinationCategory.archaeology,
    icon: Icons.change_history_rounded,
    accent: Color(0xFFB0813A),
    experiences: _immersiveTour,
    featured: true,
    photo: DestinationPhoto(
      commonsFile: 'All_Gizah_Pyramids.jpg',
      author: 'Ricardo Liberato',
      license: 'CC BY-SA 2.0',
    ),
    video360: Destination360Video(youtubeId: 'HiCX09V7iac', channel: _airPano),
  ),
  Destination(
    id: 'jerash-ruins',
    name: 'Jerash',
    location: 'Gilead hills',
    country: 'Jordan',
    period: 'Roman and Byzantine periods',
    summary:
        'One of the best preserved Roman provincial towns, with a colonnaded oval plaza.',
    description: _demoDisclosure,
    category: DestinationCategory.ancientCities,
    icon: Icons.view_column_rounded,
    accent: Color(0xFF9B6B4B),
    experiences: _siteTour,
    photo: DestinationPhoto(
      commonsFile: 'Jerash_BW_12.JPG',
      author: 'Berthold Werner',
      license: 'CC BY 3.0',
    ),
  ),
  Destination(
    id: 'acropolis-athens',
    name: 'Acropolis of Athens',
    location: 'Athens',
    country: 'Greece',
    period: 'Classical Greece',
    summary:
        'The rocky citadel crowned by the Parthenon, symbol of classical Athens.',
    description: _demoDisclosure,
    category: DestinationCategory.architecture,
    icon: Icons.temple_buddhist_rounded,
    accent: Color(0xFF4F6D8A),
    experiences: _siteTour,
    photo: DestinationPhoto(
      commonsFile: 'The_Parthenon_in_Athens.jpg',
      author: 'Steve Swayne',
      license: 'CC BY 2.0',
    ),
  ),
  Destination(
    id: 'pompeii-ruins',
    name: 'Pompeii',
    location: 'Bay of Naples',
    country: 'Italy',
    period: 'Roman Republic and Empire',
    summary:
        'A Roman town buried by Vesuvius, with streets, homes and frescoes still in place.',
    description: _demoDisclosure,
    category: DestinationCategory.archaeology,
    icon: Icons.volcano_rounded,
    accent: Color(0xFF7D4E3B),
    experiences: _siteTour,
    photo: DestinationPhoto(
      commonsFile: 'Pompeii_Forum.JPG',
      author: 'Heinz-Josef Lücking',
      license: 'CC BY-SA 3.0 DE',
    ),
  ),
  Destination(
    id: 'stonehenge',
    name: 'Stonehenge',
    location: 'Salisbury Plain',
    country: 'United Kingdom',
    period: 'Neolithic and Bronze Age',
    summary:
        'A prehistoric ring of giant standing stones aligned with the solstice sun.',
    description: _demoDisclosure,
    category: DestinationCategory.archaeology,
    icon: Icons.blur_circular_rounded,
    accent: Color(0xFF56705F),
    experiences: _siteTour,
    photo: DestinationPhoto(
      commonsFile: 'Stonehenge2007_07_30.jpg',
      author: 'garethwiscombe',
      license: 'CC BY 2.0',
    ),
  ),
  Destination(
    id: 'machu-picchu',
    name: 'Machu Picchu',
    location: 'Andes, Cusco Region',
    country: 'Peru',
    period: 'Inca Empire',
    summary:
        'An Inca citadel on a mountain ridge high above the Urubamba valley.',
    description: _demoDisclosure,
    category: DestinationCategory.ancientCities,
    icon: Icons.terrain_rounded,
    accent: Color(0xFF3F7A57),
    experiences: _siteTour,
    featured: true,
    photo: DestinationPhoto(
      commonsFile: 'Machu_Picchu,_Peru.jpg',
      author: 'Pedro Szekely',
      license: 'CC BY-SA 2.0',
    ),
  ),
  Destination(
    id: 'angkor-wat',
    name: 'Angkor Wat',
    location: 'Siem Reap',
    country: 'Cambodia',
    period: 'Khmer Empire',
    summary:
        'The vast Khmer temple city, its lotus towers mirrored in a wide moat.',
    description: _demoDisclosure,
    category: DestinationCategory.architecture,
    icon: Icons.temple_hindu_rounded,
    accent: Color(0xFF8A6A2F),
    experiences: _siteTour,
    photo: DestinationPhoto(
      commonsFile: 'Angkor_Wat.jpg',
      author: 'Bjørn Christian Tørrissen',
      license: 'CC BY-SA 3.0',
    ),
  ),
  Destination(
    id: 'great-wall',
    name: 'Great Wall of China',
    location: 'Jinshanling, near Beijing',
    country: 'China',
    period: 'Ming dynasty',
    summary:
        'Watchtowers and ramparts winding over mountain ridges across northern China.',
    description: _demoDisclosure,
    category: DestinationCategory.architecture,
    icon: Icons.fort_rounded,
    accent: Color(0xFF6B5B45),
    experiences: _immersiveTour,
    photo: DestinationPhoto(
      commonsFile: 'The_Great_Wall_of_China_at_Jinshanling-edit.jpg',
      author: 'Severin Stalder',
      license: 'CC BY-SA 3.0',
    ),
    video360: Destination360Video(youtubeId: 'Lnj7qaPA2nE', channel: _airPano),
  ),
];
