// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get languageSelectorTooltip => 'Elegir idioma';

  @override
  String get languageSelectorTitle => 'Idioma';

  @override
  String get systemLanguage => 'Usar el idioma del dispositivo';

  @override
  String get translationCoverageNotice =>
      'Vista previa de la base multilingüe: la mayor parte de la interfaz y del contenido histórico sigue en inglés. Las traducciones requieren revisión humana.';
}
