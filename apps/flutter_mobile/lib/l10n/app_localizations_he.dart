// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get languageSelectorTooltip => 'בחירת שפה';

  @override
  String get languageSelectorTitle => 'שפה';

  @override
  String get systemLanguage => 'שימוש בשפת המכשיר';

  @override
  String get translationCoverageNotice =>
      'תצוגה מקדימה של תשתית השפות: רוב הממשק והתוכן ההיסטורי עדיין באנגלית. התרגומים דורשים בדיקה אנושית.';
}
