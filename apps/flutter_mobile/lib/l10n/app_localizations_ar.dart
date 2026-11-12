// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get languageSelectorTooltip => 'اختيار اللغة';

  @override
  String get languageSelectorTitle => 'اللغة';

  @override
  String get systemLanguage => 'استخدام لغة الجهاز';

  @override
  String get translationCoverageNotice =>
      'معاينة لأساس اللغات: لا تزال معظم الواجهة والمحتويات التاريخية باللغة الإنجليزية. تتطلب الترجمات مراجعة بشرية.';
}
