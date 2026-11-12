import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/l10n/app_localizations.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Map<String, dynamic> english;

  setUpAll(() {
    english = jsonDecode(
      File('lib/l10n/app_en.arb').readAsStringSync(),
    ) as Map<String, dynamic>;
  });

  test('English ARB is the complete UI template with valid placeholders', () {
    final messageKeys = english.keys
        .where((key) => !key.startsWith('@'))
        .toSet();
    expect(messageKeys.length, greaterThanOrEqualTo(130));

    for (final key in messageKeys) {
      final metadata = english['@$key'];
      if (metadata is! Map<String, dynamic>) continue;
      final placeholders = metadata['placeholders'];
      if (placeholders is! Map<String, dynamic>) continue;
      final message = english[key]! as String;
      for (final placeholder in placeholders.keys) {
        expect(
          message,
          contains('{$placeholder'),
          reason: '$key must reference placeholder {$placeholder}.',
        );
      }
    }
  });

  test('Hebrew ARB has complete key and placeholder parity', () async {
    final hebrewValues = jsonDecode(
      File('lib/l10n/app_he.arb').readAsStringSync(),
    ) as Map<String, dynamic>;
    final englishKeys = english.keys
        .where((key) => !key.startsWith('@'))
        .toSet();
    final hebrewKeys = hebrewValues.keys
        .where((key) => !key.startsWith('@'))
        .toSet();
    expect(hebrewKeys, englishKeys);

    final placeholderPattern = RegExp(r'\{([A-Za-z][A-Za-z0-9]*)');
    for (final key in englishKeys) {
      final englishMessage = english[key]! as String;
      final hebrewMessage = hebrewValues[key]! as String;
      final englishPlaceholders = placeholderPattern
          .allMatches(englishMessage)
          .map((match) => match.group(1))
          .toSet();
      final hebrewPlaceholders = placeholderPattern
          .allMatches(hebrewMessage)
          .map((match) => match.group(1))
          .toSet();
      expect(hebrewPlaceholders, englishPlaceholders, reason: key);
    }

    const intentionallyIdentical = {
      'appTitle',
      'destinationLocation',
      'periodSemantics',
      'periodReviewSummary',
    };
    final untranslated = englishKeys
        .where((key) => !intentionallyIdentical.contains(key))
        .where((key) => hebrewValues[key] == english[key])
        .toList();
    expect(untranslated, isEmpty);

    final hebrew = await AppLocalizations.delegate.load(const Locale('he'));
    expect(hebrew.languageSelectorTitle, 'שפה');
    expect(hebrew.homeTagline, 'חוקרים את העבר. חווים את ההיסטוריה.');
    expect(hebrew.destinationResultCount(0), 'לא נמצאו יעדים');
    expect(hebrew.destinationResultCount(1), 'יעד אחד');
    expect(hebrew.destinationResultCount(3), '3 יעדים');
    expect(hebrew.narrationPositionValue('0:05', '0:17'), '0:05 מתוך 0:17');
  });

  test(
    'remaining non-English ARBs retain drafts and use English fallback',
    () async {
      const originalFoundationKeys = {
        'languageSelectorTooltip',
        'languageSelectorTitle',
        'systemLanguage',
        'translationCoverageNotice',
      };
      for (final code in ['ar', 'fr', 'es', 'de', 'it', 'pt']) {
        final values = jsonDecode(
          File('lib/l10n/app_$code.arb').readAsStringSync(),
        ) as Map<String, dynamic>;
        final translatedKeys = values.keys
            .where((key) => !key.startsWith('@'))
            .toSet();
        expect(translatedKeys, originalFoundationKeys, reason: code);
      }
      final arabic = await AppLocalizations.delegate.load(const Locale('ar'));
      expect(arabic.homeTagline, english['homeTagline']);
      expect(arabic.guideGenericFailure, english['guideGenericFailure']);
    },
  );

  test('dynamic English messages render plurals and placeholders', () async {
    final localizations = await AppLocalizations.delegate.load(
      const Locale('en'),
    );
    expect(localizations.destinationResultCount(0), '0 destinations');
    expect(localizations.destinationResultCount(1), '1 destination');
    expect(localizations.destinationResultCount(3), '3 destinations');
    expect(
      localizations.openedFromDestinationDisclosure('Petra'),
      contains('Petra'),
    );
    expect(
      localizations.narrationPositionValue('0:05', '0:17'),
      '0:05 of 0:17',
    );
  });

  test('presentation Dart files contain no hardcoded English phrases', () {
    final presentationFiles = Directory('lib/features')
        .listSync(recursive: true)
        .whereType<File>()
        .where(
          (file) =>
              file.path.endsWith('.dart') &&
              file.path.split(Platform.pathSeparator).contains('presentation'),
        );
    final phrase = RegExp(r"'[^'\n]*[A-Za-z][^'\n]* [A-Za-z][^'\n]*'");
    final failures = <String>[];
    for (final file in presentationFiles) {
      final lines = file.readAsLinesSync();
      for (var index = 0; index < lines.length; index++) {
        final line = lines[index];
        if (line.trimLeft().startsWith('import ')) continue;
        if (phrase.hasMatch(line)) {
          failures.add('${file.path}:${index + 1}: ${line.trim()}');
        }
      }
    }
    expect(failures, isEmpty, reason: failures.join('\n'));
  });
}
