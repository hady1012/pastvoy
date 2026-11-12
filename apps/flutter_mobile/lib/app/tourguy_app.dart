import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/localization/app_locale_controller.dart';
import '../core/theme/app_theme.dart';
import '../features/discover/data/local_destination_repository.dart';
import '../features/experience/data/bundled_content_pack_repository.dart';
import '../features/home/presentation/home_screen.dart';
import '../l10n/app_localizations.dart';

class TourGuyApp extends StatefulWidget {
  const TourGuyApp({this.validatedPack, this.localeController, super.key});

  final ValidatedContentPack? validatedPack;
  final AppLocaleController? localeController;

  @override
  State<TourGuyApp> createState() => _TourGuyAppState();
}

class _TourGuyAppState extends State<TourGuyApp> {
  late final AppLocaleController _localeController;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.localeController == null;
    _localeController =
        widget.localeController ??
        AppLocaleController(store: MemoryLocalePreferenceStore());
  }

  @override
  void dispose() {
    if (_ownsController) _localeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppLocaleScope(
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
  }
}
