import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../features/discover/data/local_destination_repository.dart';
import '../features/experience/data/bundled_content_pack_repository.dart';
import '../features/home/presentation/home_screen.dart';

class TourGuyApp extends StatelessWidget {
  const TourGuyApp({this.validatedPack, super.key});

  final ValidatedContentPack? validatedPack;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PastVoy',
      theme: AppTheme.light(),
      home: HomeScreen(
        repository: LocalDestinationRepository.instance,
        validatedPack: validatedPack,
      ),
    );
  }
}
