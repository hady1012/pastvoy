// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get languageSelectorTooltip => 'Scegli la lingua';

  @override
  String get languageSelectorTitle => 'Lingua';

  @override
  String get systemLanguage => 'Usa la lingua del dispositivo';

  @override
  String get translationCoverageNotice =>
      'Anteprima della base multilingue: la maggior parte dell’interfaccia e dei contenuti storici resta in inglese. Le traduzioni richiedono una revisione umana.';
}
