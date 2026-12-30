import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../time_travel/data/time_travel_repository.dart';

typedef LoadPlaces = Future<List<TimeTravelPlace>> Function();

/// Loads the bundled history once and hands it to [builder].
class HistoryLoader extends StatefulWidget {
  const HistoryLoader({
    required this.builder,
    this.loadPlaces,
    this.quiet = false,
    super.key,
  });

  final Widget Function(BuildContext context, List<TimeTravelPlace> places)
  builder;

  /// Replaced in tests.
  final LoadPlaces? loadPlaces;

  /// Shows nothing, instead of a spinner or an error, until it is loaded.
  final bool quiet;

  @override
  State<HistoryLoader> createState() => _HistoryLoaderState();
}

class _HistoryLoaderState extends State<HistoryLoader> {
  late Future<List<TimeTravelPlace>> _places = _load();

  Future<List<TimeTravelPlace>> _load() =>
      (widget.loadPlaces ?? TimeTravelRepository().loadAll)();

  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: _places,
    builder: (context, snapshot) {
      final places = snapshot.data;
      if (places != null) return widget.builder(context, places);
      if (widget.quiet) return const SizedBox.shrink();
      if (!snapshot.hasError) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: CircularProgressIndicator(),
          ),
        );
      }
      final strings = AppLocalizations.of(context);
      return Column(
        children: [
          Text(strings.guideGenericFailure),
          TextButton(
            onPressed: () => setState(() => _places = _load()),
            child: Text(strings.tryAgain),
          ),
        ],
      );
    },
  );
}
