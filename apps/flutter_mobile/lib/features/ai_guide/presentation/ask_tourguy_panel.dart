import 'package:flutter/material.dart';

import '../../../core/lock/app_lock_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../data/offline_historical_guide_repository.dart';
import '../domain/historical_guide.dart';

class AskTourGuyPanel extends StatefulWidget {
  const AskTourGuyPanel({
    required this.siteId,
    required this.periodId,
    this.repository = const OfflineHistoricalGuideRepository(),
    super.key,
  });

  final String siteId;
  final String? periodId;
  final HistoricalGuideRepository repository;

  @override
  State<AskTourGuyPanel> createState() => _AskTourGuyPanelState();
}

class _AskTourGuyPanelState extends State<AskTourGuyPanel> {
  final _controller = TextEditingController();
  String? _validationError;
  HistoricalGuideAnswer? _answer;
  String? _error;
  bool _expanded = false;
  bool _loading = false;
  int _requestGeneration = 0;

  @override
  void didUpdateWidget(covariant AskTourGuyPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.siteId != widget.siteId ||
        oldWidget.periodId != widget.periodId) {
      _requestGeneration += 1;
      _controller.clear();
      _answer = null;
      _error = null;
      _validationError = null;
      _loading = false;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Inline form validation: mirrors the repository's own checks so the most
  /// common mistakes are shown on the field before any request is made. The
  /// repository still validates everything it receives.
  String? _validateQuestion(String? value) {
    final localizations = AppLocalizations.of(context);
    final question = value?.trim() ?? '';
    if (question.isEmpty) return localizations.guideEmptyQuestionError;
    if (question.length > OfflineHistoricalGuideRepository.maxQuestionLength) {
      return localizations.guideQuestionTooLongError(
        OfflineHistoricalGuideRepository.maxQuestionLength,
      );
    }
    return null;
  }

  Future<void> _ask([String? suggestedQuestion]) async {
    if (suggestedQuestion != null) {
      _controller.text = suggestedQuestion;
      setState(() => _validationError = null);
    } else {
      final validationError = _validateQuestion(_controller.text);
      if (validationError != null) {
        setState(() => _validationError = validationError);
        return;
      }
      if (_validationError != null) setState(() => _validationError = null);
    }
    final requestGeneration = ++_requestGeneration;
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _loading = true;
      _answer = null;
      _error = null;
    });
    try {
      final answer = await widget.repository.ask(
        HistoricalGuideRequest(
          question: _controller.text,
          siteId: widget.siteId,
          periodId: widget.periodId,
          locale: Localizations.localeOf(context).languageCode,
        ),
      );
      if (!mounted || requestGeneration != _requestGeneration) return;
      setState(() => _answer = answer);
    } on HistoricalGuideInputException catch (error) {
      if (!mounted || requestGeneration != _requestGeneration) return;
      final localizations = AppLocalizations.of(context);
      setState(
        () => _error = switch (error.code) {
          HistoricalGuideInputError.empty =>
            localizations.guideEmptyQuestionError,
          HistoricalGuideInputError.tooLong =>
            localizations.guideQuestionTooLongError(
              error.maxLength ??
                  OfflineHistoricalGuideRepository.maxQuestionLength,
            ),
          HistoricalGuideInputError.unsupportedCharacters =>
            localizations.guideUnsupportedCharactersError,
        },
      );
    } catch (_) {
      if (!mounted || requestGeneration != _requestGeneration) return;
      setState(() {
        _error = AppLocalizations.of(context).guideGenericFailure;
      });
    } finally {
      if (mounted && requestGeneration == _requestGeneration) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Card(
      key: const Key('ask-tourguy-panel'),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  localizations.askPastVoy,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    localizations.offlineDemoNotLiveAi,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(localizations.askPastVoyDisclosure),
            const SizedBox(height: 12),
            if (!_expanded)
              FilledButton.icon(
                key: const Key('ask-tourguy-entry'),
                onPressed: () => setState(() => _expanded = true),
                icon: const Icon(Icons.question_answer_outlined),
                label: Text(localizations.openAskPastVoy),
              )
            else ...[
              Semantics(
                textField: true,
                label: localizations.guideQuestionSemantics,
                child: TextField(
                  key: const Key('ask-tourguy-input'),
                  controller: _controller,
                  onChanged: (value) {
                    // Typing on a soft keyboard sends no pointer events.
                    AppLockScope.read(context)?.registerActivity();
                    if (_validationError == null) return;
                    setState(() => _validationError = _validateQuestion(value));
                  },
                  enabled: !_loading,
                  maxLength: OfflineHistoricalGuideRepository.maxQuestionLength,
                  minLines: 1,
                  maxLines: 3,
                  textInputAction: TextInputAction.send,
                  onSubmitted: _loading ? null : (_) => _ask(),
                  decoration: InputDecoration(
                    labelText: localizations.guideQuestionLabel,
                    hintText: localizations.guideQuestionHint,
                    errorText: _validationError,
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                localizations.suggestedQuestions,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final question in widget.repository.suggestedQuestions)
                    ActionChip(
                      key: Key('guide-suggestion-$question'),
                      onPressed: _loading ? null : () => _ask(question),
                      avatar: const Icon(Icons.auto_awesome_outlined, size: 18),
                      label: Text(question),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  key: const Key('ask-tourguy-submit'),
                  onPressed: _loading ? null : _ask,
                  icon: const Icon(Icons.search_rounded),
                  label: Text(localizations.findOfflineAnswer),
                ),
              ),
              const SizedBox(height: 12),
              if (_loading)
                Semantics(
                  liveRegion: true,
                  label: localizations.findingOfflineAnswerSemantics,
                  child: const LinearProgressIndicator(
                    key: Key('ask-tourguy-loading'),
                  ),
                )
              else if (_error != null)
                _GuideError(message: _error!, onRetry: _ask)
              else if (_answer != null)
                _GuideAnswer(answer: _answer!)
              else
                const _GuideEmptyState(),
            ],
          ],
        ),
      ),
    );
  }
}

class _GuideEmptyState extends StatelessWidget {
  const _GuideEmptyState();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Semantics(
      label: localizations.noGuideAnswerSelectedSemantics,
      child: Text(
        localizations.guideEmptyState,
        key: const Key('ask-tourguy-empty'),
      ),
    );
  }
}

class _GuideError extends StatelessWidget {
  const _GuideError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Container(
      key: const Key('ask-tourguy-error'),
      padding: const EdgeInsetsDirectional.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(message),
          const SizedBox(height: 6),
          TextButton(
            onPressed: onRetry,
            child: Text(AppLocalizations.of(context).tryAgain),
          ),
        ],
      ),
    ),
  );
}

class _GuideAnswer extends StatelessWidget {
  const _GuideAnswer({required this.answer});

  final HistoricalGuideAnswer answer;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Semantics(
      liveRegion: true,
      container: true,
      label: answer.isSupported
          ? localizations.offlineGuideAnswerSemantics
          : localizations.unsupportedQuestionResponseSemantics,
      child: Container(
        key: const Key('ask-tourguy-answer'),
        padding: const EdgeInsetsDirectional.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizations.offlineAnswer,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(answer.text),
            const SizedBox(height: 12),
            Text(
              localizations.historicalUncertainty,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            Text(answer.uncertaintyNotice),
            if (answer.sources.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                localizations.sources,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              for (final source in answer.sources)
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.description_outlined),
                  title: Text(source.title),
                  subtitle: Text(
                    localizations.sourceMetadataDisclosure(source.locator),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
