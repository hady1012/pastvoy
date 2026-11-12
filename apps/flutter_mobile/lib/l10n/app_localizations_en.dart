// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get languageSelectorTooltip => 'Choose language';

  @override
  String get languageSelectorTitle => 'Language';

  @override
  String get systemLanguage => 'Use device language';

  @override
  String get translationCoverageNotice =>
      'Language foundation preview: most interface and historical content remains in English. Translations require human review.';
}
