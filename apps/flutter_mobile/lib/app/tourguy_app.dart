import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../features/discover/data/local_destination_repository.dart';
import '../features/home/presentation/home_screen.dart';

class TourGuyApp extends StatelessWidget {
  const TourGuyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TourGuy',
      theme: AppTheme.light(),
      home: HomeScreen(repository: LocalDestinationRepository.instance),
    );
  }
}
