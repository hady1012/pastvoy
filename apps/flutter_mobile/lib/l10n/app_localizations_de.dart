// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get languageSelectorTooltip => 'Sprache auswählen';

  @override
  String get languageSelectorTitle => 'Sprache';

  @override
  String get systemLanguage => 'Gerätesprache verwenden';

  @override
  String get translationCoverageNotice =>
      'Vorschau der Sprachgrundlage: Der Großteil der Benutzeroberfläche und der historischen Inhalte bleibt auf Englisch. Übersetzungen müssen von Menschen geprüft werden.';
}
