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

    final placeholderPattern = RegExp(r'\{([A-Za-z][A-Za-z0-9]*)(?=[},])');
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
    'Arabic ARB has complete keys, placeholders, and plural forms',
    () async {
      final arabicValues = jsonDecode(
        File('lib/l10n/app_ar.arb').readAsStringSync(),
      ) as Map<String, dynamic>;
      final englishKeys = english.keys
          .where((key) => !key.startsWith('@'))
          .toSet();
      final arabicKeys = arabicValues.keys
          .where((key) => !key.startsWith('@'))
          .toSet();
      expect(arabicKeys, englishKeys);

      final placeholderPattern = RegExp(r'\{([A-Za-z][A-Za-z0-9]*)(?=[},])');
      for (final key in englishKeys) {
        final englishMessage = english[key]! as String;
        final arabicMessage = arabicValues[key]! as String;
        final englishPlaceholders = placeholderPattern
            .allMatches(englishMessage)
            .map((match) => match.group(1))
            .toSet();
        final arabicPlaceholders = placeholderPattern
            .allMatches(arabicMessage)
            .map((match) => match.group(1))
            .toSet();
        expect(arabicPlaceholders, englishPlaceholders, reason: key);
      }

      final untranslated = englishKeys
          .where((key) => key != 'appTitle')
          .where((key) => arabicValues[key] == english[key])
          .toList();
      expect(untranslated, isEmpty);

      final arabic = await AppLocalizations.delegate.load(const Locale('ar'));
      expect(arabic.homeTagline, 'استكشف الماضي. عِش التاريخ.');
      expect(arabic.destinationResultCount(0), 'لا توجد وجهات');
      expect(arabic.destinationResultCount(1), 'وجهة واحدة');
      expect(arabic.destinationResultCount(2), 'وجهتان');
      expect(arabic.destinationResultCount(3), contains('3'));
      expect(arabic.destinationResultCount(11), contains('11'));
      expect(arabic.destinationResultCount(100), contains('100'));
      expect(arabic.validatedAssetCount(0), contains('أي أصل'));
      expect(arabic.validatedAssetCount(2), contains('أصلان'));
      expect(arabic.validatedAssetCount(5), contains('5'));
      expect(arabic.validatedAssetCount(11), contains('11'));
      expect(arabic.validatedAssetCount(100), contains('100'));

      final generatedSource = File('lib/l10n/app_localizations_ar.dart')
          .readAsStringSync();
      expect(generatedSource, isNot(contains('\u2068')));
      expect(generatedSource, isNot(contains('\u2069')));
      expect(generatedSource, contains(r'\u2068'));
      expect(generatedSource, contains(r'\u2069'));
    },
  );

  test('French ARB has complete keys, placeholders, and plurals', () async {
    final frenchValues = jsonDecode(
      File('lib/l10n/app_fr.arb').readAsStringSync(),
    ) as Map<String, dynamic>;
    final englishKeys = english.keys
        .where((key) => !key.startsWith('@'))
        .toSet();
    final frenchKeys = frenchValues.keys
        .where((key) => !key.startsWith('@'))
        .toSet();
    expect(frenchKeys, englishKeys);

    final placeholderPattern = RegExp(r'\{([A-Za-z][A-Za-z0-9]*)(?=[},])');
    for (final key in englishKeys) {
      final englishMessage = english[key]! as String;
      final frenchMessage = frenchValues[key]! as String;
      final englishPlaceholders = placeholderPattern
          .allMatches(englishMessage)
          .map((match) => match.group(1))
          .toSet();
      final frenchPlaceholders = placeholderPattern
          .allMatches(frenchMessage)
          .map((match) => match.group(1))
          .toSet();
      expect(frenchPlaceholders, englishPlaceholders, reason: key);
    }

    const intentionallyIdentical = {
      'appTitle',
      'categoryArchitecture',
      'destinationLocation',
      'distanceKm',
      'periodSemantics',
      'periodReviewSummary',
      'sources',
    };
    final untranslated = englishKeys
        .where((key) => !intentionallyIdentical.contains(key))
        .where((key) => frenchValues[key] == english[key])
        .toList();
    expect(untranslated, isEmpty);

    final french = await AppLocalizations.delegate.load(const Locale('fr'));
    expect(french.homeTagline, 'Explorez le passé. Vivez l’histoire.');
    expect(french.destinationResultCount(0), 'Aucune destination');
    expect(french.destinationResultCount(1), '1 destination');
    expect(french.destinationResultCount(3), '3 destinations');
    expect(french.validatedAssetCount(0), startsWith('Aucune ressource'));
    expect(french.validatedAssetCount(1), startsWith('1 ressource'));
    expect(french.validatedAssetCount(3), startsWith('3 ressources'));
    expect(french.narrationPositionValue('0:05', '0:17'), '0:05 sur 0:17');
  });

  test(
    'Spanish, German, Italian and Portuguese are fully translated',
    () async {
      final placeholderPattern = RegExp(r'\{([A-Za-z][A-Za-z0-9]*)(?=[},])');
      final englishKeys = english.keys
          .where((key) => !key.startsWith('@'))
          .toSet();
      for (final code in ['es', 'de', 'it', 'pt']) {
        final values = jsonDecode(
          File('lib/l10n/app_$code.arb').readAsStringSync(),
        ) as Map<String, dynamic>;
        final keys = values.keys.where((key) => !key.startsWith('@')).toSet();
        expect(keys, englishKeys, reason: code);
        for (final key in englishKeys) {
          final englishPlaceholders = placeholderPattern
              .allMatches(english[key]! as String)
              .map((match) => match.group(1))
              .toSet();
          final translatedPlaceholders = placeholderPattern
              .allMatches(values[key]! as String)
              .map((match) => match.group(1))
              .toSet();
          expect(
            translatedPlaceholders,
            englishPlaceholders,
            reason: '$code $key',
          );
        }
        // Only names and a few words that are the same in both languages
        // may match English.
        final untranslated = englishKeys
            .where((key) => values[key] == english[key])
            .toList();
        expect(
          untranslated.length,
          lessThan(10),
          reason: '$code $untranslated',
        );
      }
      final spanish = await AppLocalizations.delegate.load(const Locale('es'));
      expect(spanish.homeTagline, 'Explora el pasado. Vive la historia.');
      expect(spanish.destinationResultCount(3), '3 destinos');
      final german = await AppLocalizations.delegate.load(const Locale('de'));
      expect(german.takeMeBack, 'Zurück in die Zeit');
      final italian = await AppLocalizations.delegate.load(const Locale('it'));
      expect(italian.quizScore(2, 3), 'Hai risposto bene a 2 su 3');
      final portuguese = await AppLocalizations.delegate.load(
        const Locale('pt'),
      );
      expect(portuguese.visitedProgress(1, 12), 'Você visitou 1 de 12 lugares');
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
