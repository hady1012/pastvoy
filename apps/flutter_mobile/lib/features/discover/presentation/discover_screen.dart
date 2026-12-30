import 'package:flutter/material.dart';

import '../../../core/lock/app_lock_controller.dart';
import '../../../l10n/app_localizations.dart';
import '../data/local_destination_repository.dart';
import '../domain/destination.dart';
import '../../history/domain/place_facts.dart';
import '../../experience/data/bundled_content_pack_repository.dart';
import '../../sites_map/presentation/sites_map_screen.dart';
import 'destination_details_screen.dart';
import 'widgets/destination_card.dart';

enum _Sort { suggested, name, country, oldest }

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({
    required this.repository,
    this.validatedPack,
    super.key,
  });

  final LocalDestinationRepository repository;
  final ValidatedContentPack? validatedPack;

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final _searchController = TextEditingController();
  DestinationCategory? _category;
  String? _country;
  _Sort _sort = _Sort.suggested;

  List<Destination> get _results {
    final results = widget.repository.search(
      query: _searchController.text,
      category: _category,
      country: _country,
    );
    int byName(Destination a, Destination b) => a.name.compareTo(b.name);
    switch (_sort) {
      case _Sort.suggested:
        break;
      case _Sort.name:
        results.sort(byName);
      case _Sort.country:
        results.sort((a, b) {
          final byCountry = a.country.compareTo(b.country);
          return byCountry != 0 ? byCountry : byName(a, b);
        });
      case _Sort.oldest:
        // Places without a known year go last.
        int year(Destination place) => oldestYear(place.id) ?? 9999;
        results.sort((a, b) => year(a).compareTo(year(b)));
    }
    return results;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _category = null;
      _country = null;
    });
  }

  void _openDetails(Destination destination) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DestinationDetailsScreen(
          destination: destination,
          validatedPack: widget.validatedPack,
        ),
      ),
    );
  }

  void _openMap() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SitesMapScreen(
          destinations: widget.repository.destinations,
          onOpen: _openDetails,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final results = _results;
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final destinationCardExtent =
        380.0 + ((textScale - 1).clamp(0.0, 1.5) * 160);
    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.discoverTitle),
        actions: [
          IconButton(
            key: const Key('open-sites-map'),
            tooltip: localizations.sitesMapTitle,
            onPressed: _openMap,
            icon: const Icon(Icons.map_outlined),
          ),
        ],
      ),
      body: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    localizations.discoverHeading,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(localizations.discoverDisclosure),
                  const SizedBox(height: 18),
                  TextField(
                    key: const Key('destination-search'),
                    controller: _searchController,
                    onChanged: (_) {
                      // Typing on a soft keyboard sends no pointer events.
                      AppLockScope.read(context)?.registerActivity();
                      setState(() {});
                    },
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      labelText: localizations.searchDestinationsLabel,
                      hintText: localizations.searchDestinationsHint,
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _searchController.text.isEmpty
                          ? null
                          : IconButton(
                              tooltip: localizations.clearSearchTooltip,
                              onPressed: () {
                                _searchController.clear();
                                setState(() {});
                              },
                              icon: const Icon(Icons.close_rounded),
                            ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    localizations.categoryLabel,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilterChip(
                        label: Text(localizations.allLabel),
                        selected: _category == null,
                        onSelected: (_) => setState(() => _category = null),
                      ),
                      for (final category in DestinationCategory.values)
                        FilterChip(
                          label: Text(switch (category) {
                            DestinationCategory.ancientCities =>
                              localizations.categoryAncientCities,
                            DestinationCategory.architecture =>
                              localizations.categoryArchitecture,
                            DestinationCategory.archaeology =>
                              localizations.categoryArchaeology,
                          }),
                          selected: _category == category,
                          onSelected: (_) =>
                              setState(() => _category = category),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String?>(
                    initialValue: _country,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: localizations.countryLabel,
                      prefixIcon: const Icon(Icons.public_rounded),
                    ),
                    items: [
                      DropdownMenuItem<String?>(
                        value: null,
                        child: Text(localizations.allCountries),
                      ),
                      ...widget.repository.countries.map(
                        (country) => DropdownMenuItem<String?>(
                          value: country,
                          child: Text(country),
                        ),
                      ),
                    ],
                    onChanged: (value) => setState(() => _country = value),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<_Sort>(
                    key: const Key('sort-places'),
                    initialValue: _sort,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: localizations.sortLabel,
                      prefixIcon: const Icon(Icons.sort_rounded),
                    ),
                    items: [
                      for (final sort in _Sort.values)
                        DropdownMenuItem(
                          value: sort,
                          child: Text(switch (sort) {
                            _Sort.suggested => localizations.sortSuggested,
                            _Sort.name => localizations.sortName,
                            _Sort.country => localizations.sortCountry,
                            _Sort.oldest => localizations.sortOldest,
                          }),
                        ),
                    ],
                    onChanged: (value) => setState(() => _sort = value!),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    localizations.destinationResultCount(results.length),
                    key: const Key('result-count'),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),
          if (results.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: _EmptyResults(onReset: _clearFilters),
            )
          else
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 4, 20, 32),
              sliver: SliverLayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.crossAxisExtent >= 760 ? 2 : 1;
                  // Phones: one card per row, each as tall as its content, so long
                  // names, RTL text and large accessibility text never overflow.
                  if (columns == 1) {
                    return SliverList.separated(
                      itemCount: results.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 16),
                      itemBuilder: (context, index) => DestinationCard(
                        destination: results[index],
                        onTap: () => _openDetails(results[index]),
                      ),
                    );
                  }
                  return SliverGrid.builder(
                    itemCount: results.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      mainAxisExtent: destinationCardExtent,
                    ),
                    itemBuilder: (context, index) => DestinationCard(
                      destination: results[index],
                      onTap: () => _openDetails(results[index]),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _EmptyResults extends StatelessWidget {
  const _EmptyResults({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 56,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              localizations.noDestinationsFound,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              localizations.emptyDestinationGuidance,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 18),
            OutlinedButton(
              onPressed: onReset,
              child: Text(localizations.resetFilters),
            ),
          ],
        ),
      ),
    );
  }
}
