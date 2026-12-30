import 'package:flutter/material.dart';

import '../../../core/lock/app_lock_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../../discover/data/local_destination_repository.dart';
import '../../toolbox/presentation/tool_page.dart';
import '../domain/place_facts.dart';
import 'history_loader.dart';

/// Searches the history of all places at once.
class HistorySearchScreen extends StatefulWidget {
  const HistorySearchScreen({this.loadPlaces, super.key});

  final LoadPlaces? loadPlaces;

  @override
  State<HistorySearchScreen> createState() => _HistorySearchScreenState();
}

class _HistorySearchScreenState extends State<HistorySearchScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    const catalog = LocalDestinationRepository.instance;
    return ToolPage(
      title: strings.historySearchTitle,
      children: [
        TextField(
          key: const Key('history-search'),
          onChanged: (value) {
            // Typing on a soft keyboard sends no pointer events.
            AppLockScope.read(context)?.registerActivity();
            setState(() => _query = value);
          },
          decoration: InputDecoration(
            labelText: strings.historySearchHint,
            prefixIcon: const Icon(Icons.search_rounded),
          ),
        ),
        const SizedBox(height: 12),
        HistoryLoader(
          loadPlaces: widget.loadPlaces,
          builder: (context, places) {
            final facts = searchFacts(
              placeFacts(places, Localizations.localeOf(context).languageCode),
              _query,
              (id) => catalog.byId(id)?.name ?? '',
            );
            if (_query.trim().isEmpty) return const SizedBox.shrink();
            if (facts.isEmpty) return Text(strings.historySearchEmpty);
            return Column(
              children: [
                for (final fact in facts)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      title: Text(
                        '${catalog.byId(fact.destinationId)?.name} · '
                        '${fact.period}',
                      ),
                      subtitle: Text(fact.text),
                      onTap: () {
                        final place = catalog.byId(fact.destinationId);
                        if (place != null) openDestination(context, place);
                      },
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
