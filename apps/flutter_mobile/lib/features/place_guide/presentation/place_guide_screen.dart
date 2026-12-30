import 'package:flutter/material.dart';

import '../../../core/lock/app_lock_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../../discover/domain/destination.dart';
import '../../time_travel/data/time_travel_repository.dart';
import '../domain/place_guide.dart';

/// "Ask PastVoy": questions about one place, answered offline.
class PlaceGuideScreen extends StatefulWidget {
  const PlaceGuideScreen({required this.destination, this.loadPlace, super.key});

  final Destination destination;

  /// Replaced in tests; the default reads the bundled history.
  final Future<TimeTravelPlace?> Function(String destinationId)? loadPlace;

  @override
  State<PlaceGuideScreen> createState() => _PlaceGuideScreenState();
}

class _PlaceGuideScreenState extends State<PlaceGuideScreen> {
  final _question = TextEditingController();
  late Future<TimeTravelPlace?> _place;
  String? _inputError;

  /// Null until something has been asked; empty when nothing matched.
  List<GuideFact>? _answer;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    final load = widget.loadPlace ?? TimeTravelRepository().forDestination;
    _place = load(widget.destination.id);
  }

  @override
  void dispose() {
    _question.dispose();
    super.dispose();
  }

  void _ask(PlaceGuide guide) {
    final question = _question.text.trim();
    if (question.isEmpty) {
      setState(
        () =>
            _inputError = AppLocalizations.of(context).guideEmptyQuestionError,
      );
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _inputError = null;
      _answer = guide.ask(question);
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(strings.askPastVoy)),
      body: SafeArea(
        child: FutureBuilder<TimeTravelPlace?>(
          future: _place,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            final place = snapshot.data;
            if (place == null) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(strings.guideGenericFailure),
                    TextButton(
                      onPressed: () => setState(_load),
                      child: Text(strings.tryAgain),
                    ),
                  ],
                ),
              );
            }
            final guide = PlaceGuide(
              place,
              Localizations.localeOf(context).languageCode,
            );
            return _buildGuide(context, guide);
          },
        ),
      ),
    );
  }

  Widget _buildGuide(BuildContext context, PlaceGuide guide) {
    final strings = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final answer = _answer;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(widget.destination.name, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 6),
            Text(strings.placeGuideIntro),
            const SizedBox(height: 20),
            TextField(
              key: const Key('place-guide-input'),
              controller: _question,
              maxLength: PlaceGuide.maxQuestionLength,
              minLines: 1,
              maxLines: 3,
              textInputAction: TextInputAction.search,
              onChanged: (_) {
                // Typing on a soft keyboard sends no pointer events.
                AppLockScope.read(context)?.registerActivity();
                if (_inputError != null) setState(() => _inputError = null);
              },
              onSubmitted: (_) => _ask(guide),
              decoration: InputDecoration(
                labelText: strings.placeGuideQuestion,
                errorText: _inputError,
              ),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              key: const Key('place-guide-ask'),
              onPressed: () => _ask(guide),
              icon: const Icon(Icons.search_rounded),
              label: Text(strings.findOfflineAnswer),
            ),
            const SizedBox(height: 20),
            Text(
              strings.placeGuidePeriods,
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final period in guide.periods)
                  ActionChip(
                    label: Text(period),
                    onPressed: () => setState(() {
                      _inputError = null;
                      _answer = guide.about(period);
                    }),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            if (answer != null)
              Semantics(
                liveRegion: true,
                child: answer.isEmpty
                    ? Text(
                        strings.placeGuideNoMatch,
                        key: const Key('place-guide-no-match'),
                      )
                    : Column(
                        key: const Key('place-guide-answer'),
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final fact in answer) _FactCard(fact: fact),
                        ],
                      ),
              ),
          ],
        ),
      ),
    );
  }
}

class _FactCard extends StatelessWidget {
  const _FactCard({required this.fact});

  final GuideFact fact;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 10),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(fact.period, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 6),
          Text(fact.text),
        ],
      ),
    ),
  );
}
