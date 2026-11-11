import 'package:flutter/material.dart';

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
      _loading = false;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _ask([String? suggestedQuestion]) async {
    if (suggestedQuestion != null) _controller.text = suggestedQuestion;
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
      setState(() => _error = error.message);
    } catch (_) {
      if (!mounted || requestGeneration != _requestGeneration) return;
      setState(() {
        _error = 'The offline guide could not answer right now. No historical claim was generated.';
      });
    } finally {
      if (mounted && requestGeneration == _requestGeneration) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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
                  'Ask TourGuy',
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
                  child: const Text(
                    'OFFLINE DEMO · NOT LIVE AI',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Explore source-linked explanations for this synthetic fixture. Questions stay on this device and are matched to predefined educational answers.',
            ),
            const SizedBox(height: 12),
            if (!_expanded)
              FilledButton.icon(
                key: const Key('ask-tourguy-entry'),
                onPressed: () => setState(() => _expanded = true),
                icon: const Icon(Icons.question_answer_outlined),
                label: const Text('Open Ask TourGuy'),
              )
            else ...[
              Semantics(
                textField: true,
                label: 'Question for the offline TourGuy demonstration',
                child: TextField(
                  key: const Key('ask-tourguy-input'),
                  controller: _controller,
                  enabled: !_loading,
                  maxLength: OfflineHistoricalGuideRepository.maxQuestionLength,
                  minLines: 1,
                  maxLines: 3,
                  textInputAction: TextInputAction.send,
                  onSubmitted: _loading ? null : (_) => _ask(),
                  decoration: const InputDecoration(
                    labelText: 'Ask about this experience',
                    hintText: 'Which details are historically verified?',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Suggested questions',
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
                  label: const Text('Find offline answer'),
                ),
              ),
              const SizedBox(height: 12),
              if (_loading)
                Semantics(
                  liveRegion: true,
                  label: 'Finding a source-linked offline answer',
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
  Widget build(BuildContext context) => Semantics(
    label: 'No guide answer selected yet',
    child: const Text(
      'Choose a suggested question or enter your own. Unsupported questions receive a safe explanation instead of a guess.',
      key: Key('ask-tourguy-empty'),
    ),
  );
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
          TextButton(onPressed: onRetry, child: const Text('Try again')),
        ],
      ),
    ),
  );
}

class _GuideAnswer extends StatelessWidget {
  const _GuideAnswer({required this.answer});

  final HistoricalGuideAnswer answer;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    container: true,
    label: answer.isSupported
        ? 'Offline guide answer'
        : 'Unsupported question response',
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
            'Offline answer',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 6),
          Text(answer.text),
          const SizedBox(height: 12),
          Text(
            'Historical uncertainty',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          Text(answer.uncertaintyNotice),
          if (answer.sources.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text('Sources', style: Theme.of(context).textTheme.titleSmall),
            for (final source in answer.sources)
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.description_outlined),
                title: Text(source.title),
                subtitle: Text(
                  '${source.locator} · Engineering metadata, not historical evidence',
                ),
              ),
          ],
        ],
      ),
    ),
  );
}
