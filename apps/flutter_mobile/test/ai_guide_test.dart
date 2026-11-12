import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_mobile/core/theme/app_theme.dart';
import 'package:flutter_mobile/features/ai_guide/data/offline_historical_guide_repository.dart';
import 'package:flutter_mobile/features/ai_guide/domain/historical_guide.dart';
import 'package:flutter_mobile/features/ai_guide/presentation/ask_tourguy_panel.dart';
import 'package:flutter_mobile/l10n/app_localizations.dart';

void main() {
  test('offline guide returns allowlisted sources and uncertainty', () async {
    final answer =
        await const OfflineHistoricalGuideRepository(
          responseDelay: Duration.zero,
        ).ask(
          const HistoricalGuideRequest(
            question: 'Which details are historically verified?',
            siteId: 'synthetic-site',
            periodId: 'fictional-period',
            locale: 'en',
          ),
        );

    expect(answer.isSupported, isTrue);
    expect(answer.isLiveAiInference, isFalse);
    expect(answer.sources, isNotEmpty);
    expect(
      answer.sources.every((source) => !source.isHistoricalEvidence),
      isTrue,
    );
    expect(answer.uncertaintyNotice, contains('historical verification'));
  });

  test('unsupported question is not guessed', () async {
    final answer =
        await const OfflineHistoricalGuideRepository(
          responseDelay: Duration.zero,
        ).ask(
          const HistoricalGuideRequest(
            question: 'Who sold bread here on a Tuesday?',
            siteId: 'synthetic-site',
            periodId: null,
            locale: 'en',
          ),
        );

    expect(answer.isSupported, isFalse);
    expect(answer.sources, isEmpty);
    expect(answer.text, contains('does not have a reviewed answer'));
  });

  test('guide rejects empty, oversized, and control-character input', () async {
    const repository = OfflineHistoricalGuideRepository(
      responseDelay: Duration.zero,
    );

    for (final question in [
      '',
      List.filled(241, 'x').join(),
      'unsafe\u0001text',
    ]) {
      await expectLater(
        repository.ask(
          HistoricalGuideRequest(
            question: question,
            siteId: 'synthetic-site',
            periodId: null,
            locale: 'en',
          ),
        ),
        throwsA(isA<HistoricalGuideInputException>()),
      );
    }
  });

  testWidgets('Ask PastVoy opens and renders a source-linked answer', (
    tester,
  ) async {
    await _pumpPanel(tester);

    expect(find.text('Ask PastVoy'), findsOneWidget);
    expect(find.text('OFFLINE DEMO · NOT LIVE AI'), findsOneWidget);
    await tester.tap(find.byKey(const Key('ask-tourguy-entry')));
    await tester.pump();
    expect(find.byKey(const Key('ask-tourguy-empty')), findsOneWidget);

    await tester.tap(
      find.byKey(
        const Key('guide-suggestion-Which details are historically verified?'),
      ),
    );
    await tester.pump();
    expect(find.byKey(const Key('ask-tourguy-loading')), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byKey(const Key('ask-tourguy-answer')), findsOneWidget);
    expect(find.text('Historical uncertainty'), findsOneWidget);
    expect(find.text('Sources'), findsOneWidget);
    expect(find.text('Bundled synthetic content manifest'), findsOneWidget);
    expect(find.textContaining('not historical evidence'), findsWidgets);
  });

  testWidgets('Ask PastVoy safely handles unsupported questions', (
    tester,
  ) async {
    await _pumpPanel(tester);
    await tester.tap(find.byKey(const Key('ask-tourguy-entry')));
    await tester.pump();
    await tester.enterText(
      find.byKey(const Key('ask-tourguy-input')),
      'Who was the mayor?',
    );
    await tester.tap(find.byKey(const Key('ask-tourguy-submit')));
    await tester.pump(const Duration(milliseconds: 300));

    expect(
      find.textContaining('does not have a reviewed answer'),
      findsOneWidget,
    );
    expect(find.text('Sources'), findsNothing);
  });

  testWidgets('period change clears the previous answer context', (
    tester,
  ) async {
    await _pumpPanel(tester, periodId: 'period-one');
    await tester.tap(find.byKey(const Key('ask-tourguy-entry')));
    await tester.pump();
    await tester.tap(
      find.byKey(
        const Key('guide-suggestion-Which details are historically verified?'),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const Key('ask-tourguy-answer')), findsOneWidget);

    await _pumpPanel(tester, periodId: 'period-two');
    expect(find.byKey(const Key('ask-tourguy-answer')), findsNothing);
    expect(find.byKey(const Key('ask-tourguy-empty')), findsOneWidget);
  });

  testWidgets('Ask PastVoy exposes an error state and retry control', (
    tester,
  ) async {
    await _pumpPanel(tester, repository: const _FailingRepository());
    await tester.tap(find.byKey(const Key('ask-tourguy-entry')));
    await tester.pump();
    await tester.enterText(
      find.byKey(const Key('ask-tourguy-input')),
      'A valid question',
    );
    await tester.tap(find.byKey(const Key('ask-tourguy-submit')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('ask-tourguy-error')), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('Ask PastVoy reflows at 2x text in RTL', (tester) async {
    await tester.binding.setSurfaceSize(const Size(430, 932));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: AppTheme.light(),
        home: Builder(
          builder: (context) => Directionality(
            textDirection: TextDirection.rtl,
            child: MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(2)),
              child: const Scaffold(
                body: SingleChildScrollView(
                  child: AskTourGuyPanel(
                    siteId: 'synthetic-site',
                    periodId: 'fictional-period',
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.byKey(const Key('ask-tourguy-entry')));
    await tester.pump();

    expect(tester.takeException(), isNull);
    final input = find.byKey(const Key('ask-tourguy-input'));
    expect(input, findsOneWidget);
    expect(
      tester.getSemantics(input).label,
      contains('Question for the offline PastVoy demonstration'),
    );
    semantics.dispose();
  });
}

Future<void> _pumpPanel(
  WidgetTester tester, {
  HistoricalGuideRepository repository =
      const OfflineHistoricalGuideRepository(),
  String periodId = 'fictional-period',
}) async {
  await tester.binding.setSurfaceSize(const Size(430, 932));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.light(),
      home: Scaffold(
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: AskTourGuyPanel(
            siteId: 'synthetic-site',
            periodId: periodId,
            repository: repository,
          ),
        ),
      ),
    ),
  );
}

class _FailingRepository implements HistoricalGuideRepository {
  const _FailingRepository();

  @override
  List<String> get suggestedQuestions => const ['A valid question'];

  @override
  Future<HistoricalGuideAnswer> ask(HistoricalGuideRequest request) =>
      Future<HistoricalGuideAnswer>.error(StateError('fixture failure'));
}
