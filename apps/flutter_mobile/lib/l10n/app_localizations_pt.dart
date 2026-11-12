// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get languageSelectorTooltip => 'Escolher idioma';

  @override
  String get languageSelectorTitle => 'Idioma';

  @override
  String get systemLanguage => 'Usar o idioma do dispositivo';

  @override
  String get translationCoverageNotice =>
      'Prévia da base multilíngue: a maior parte da interface e do conteúdo histórico permanece em inglês. As traduções exigem revisão humana.';
}
