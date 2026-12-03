import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/localization/app_locale_controller.dart';
import '../core/theme/app_theme.dart';
import '../features/discover/data/local_destination_repository.dart';
import '../features/discover/data/saved_destinations_store.dart';
import '../features/discover/presentation/saved_destinations_controller.dart';
import '../features/experience/data/bundled_content_pack_repository.dart';
import '../features/home/presentation/home_screen.dart';
import '../l10n/app_localizations.dart';

class TourGuyApp extends StatefulWidget {
  const TourGuyApp({
    this.validatedPack,
    this.localeController,
    this.savedDestinationsStore,
    super.key,
  });

  final ValidatedContentPack? validatedPack;
  final AppLocaleController? localeController;
  final SavedDestinationsStore? savedDestinationsStore;

  @override
  State<TourGuyApp> createState() => _TourGuyAppState();
}

class _TourGuyAppState extends State<TourGuyApp> {
  late final AppLocaleController _localeController;
  late final bool _ownsController;
  SavedDestinationsController? _savedDestinations;

  @override
  void initState() {
    super.initState();
    final store = widget.savedDestinationsStore;
    if (store != null) {
      final controller = SavedDestinationsController(store);
      _savedDestinations = controller;
      unawaited(controller.load());
    }
    _ownsController = widget.localeController == null;
    _localeController =
        widget.localeController ??
        AppLocaleController(store: MemoryLocalePreferenceStore());
  }

  @override
  void dispose() {
    _savedDestinations?.dispose();
    if (_ownsController) _localeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final app = AppLocaleScope(
      controller: _localeController,
      child: AnimatedBuilder(
        animation: _localeController,
        builder: (context, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          theme: AppTheme.light(),
          locale: _localeController.locale,
          supportedLocales: AppLocaleController.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: HomeScreen(
            repository: LocalDestinationRepository.instance,
            validatedPack: widget.validatedPack,
          ),
        ),
      ),
    );
    final saved = _savedDestinations;
    return saved == null
        ? app
        : SavedDestinationsScope(controller: saved, child: app);
  }
}
