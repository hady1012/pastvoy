// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get languageSelectorTooltip => 'Choisir la langue';

  @override
  String get languageSelectorTitle => 'Langue';

  @override
  String get systemLanguage => 'Utiliser la langue de l’appareil';

  @override
  String get translationCoverageNotice =>
      'Aperçu de la base multilingue : la majeure partie de l’interface et du contenu historique reste en anglais. Les traductions doivent être révisées par une personne.';
}
