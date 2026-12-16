import 'package:flutter/material.dart';

import '../../../core/localization/language_selector.dart';
import '../../../l10n/app_localizations.dart';
import '../../discover/data/local_destination_repository.dart';
import '../../discover/domain/destination.dart';
import '../../discover/presentation/destination_details_screen.dart';
import '../../discover/presentation/discover_screen.dart';
import '../../discover/presentation/widgets/destination_artwork.dart';
import '../../discover/presentation/widgets/destination_card.dart';
import '../../discover/presentation/saved_destinations_controller.dart';
import '../../discover/presentation/saved_destinations_screen.dart';
import '../../experience/data/bundled_content_pack_repository.dart';
import '../../settings/presentation/settings_screen.dart';
import 'widgets/your_journey_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({required this.repository, this.validatedPack, super.key});

  final LocalDestinationRepository repository;
  final ValidatedContentPack? validatedPack;

  void _openDiscover(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DiscoverScreen(
          repository: repository,
          validatedPack: validatedPack,
        ),
      ),
    );
  }

  void _openDetails(BuildContext context, Destination destination) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DestinationDetailsScreen(
          destination: destination,
          validatedPack: validatedPack,
        ),
      ),
    );
  }

  Widget _featuredCard(BuildContext context, Destination destination) =>
      DestinationCard(
        destination: destination,
        onTap: () => _openDetails(context, destination),
      );

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final saved = SavedDestinationsScope.maybeOf(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const _Wordmark(),
        actions: [
          const LanguageSelectorButton(),
          if (saved != null)
            IconButton(
              key: const Key('open-saved-destinations'),
              tooltip: localizations.savedDestinations,
              icon: const Icon(Icons.bookmarks_outlined),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SavedDestinationsScreen(
                    repository: repository,
                    controller: saved,
                    validatedPack: validatedPack,
                  ),
                ),
              ),
            ),
          IconButton(
            tooltip: localizations.aboutOfflineAccessTooltip,
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              showDragHandle: true,
              builder: (_) => const _OfflineSheet(),
            ),
            icon: const Icon(Icons.offline_bolt_outlined),
          ),
          const SettingsButton(),
          const SizedBox(width: 8),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: LanguageCoverageNotice()),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 18, 20, 28),
              child: _Hero(
                backdrop: repository.featured.firstWhere(
                  (destination) => destination.video360 != null,
                  orElse: () => repository.featured.first,
                ),
                onDiscover: () => _openDiscover(context),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      localizations.featuredDestinations,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  Flexible(
                    child: TextButton(
                      onPressed: () => _openDiscover(context),
                      child: Text(
                        localizations.viewAll,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 14, 20, 28),
            sliver: SliverLayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.crossAxisExtent >= 760 ? 3 : 1;
                final featured = repository.featured;
                return SliverList.builder(
                  itemCount: (featured.length + columns - 1) ~/ columns,
                  itemBuilder: (context, row) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (var column = 0; column < columns; column++) ...[
                          if (column > 0) const SizedBox(width: 16),
                          Expanded(
                            child: row * columns + column < featured.length
                                ? _featuredCard(
                                    context,
                                    featured[row * columns + column],
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 36),
              child: FilledButton.icon(
                onPressed: () => _openDiscover(context),
                icon: const Icon(Icons.travel_explore_rounded),
                label: Text(localizations.discoverHistoricalDestinations),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 36),
              child: YourJourneySection(
                repository: repository,
                validatedPack: validatedPack,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Wordmark extends StatelessWidget {
  const _Wordmark();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final mediaQuery = MediaQuery.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final useCompactWordmark =
            constraints.maxWidth < 220 ||
            mediaQuery.size.width < 360 ||
            mediaQuery.textScaler.scale(1) >= 2;
        return Semantics(
          label: localizations.brandSemantics,
          header: true,
          excludeSemantics: true,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.travel_explore_rounded,
                color: Theme.of(context).colorScheme.primary,
              ),
              if (!useCompactWordmark) ...[
                const SizedBox(width: 9),
                Text(
                  localizations.appTitle,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.backdrop, required this.onDiscover});

  final Destination backdrop;
  final VoidCallback onDiscover;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final localizations = AppLocalizations.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: Stack(
        children: [
          Positioned.fill(
            child: ExcludeSemantics(
              child: DestinationArtwork(
                destination: backdrop,
                height: 420,
                showCredit: false,
              ),
            ),
          ),
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x66000000), Color(0xD9000000)],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(26),
            child: _HeroContent(
              onDiscover: onDiscover,
              colors: colors,
              localizations: localizations,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroContent extends StatelessWidget {
  const _HeroContent({
    required this.onDiscover,
    required this.colors,
    required this.localizations,
  });

  final VoidCallback onDiscover;
  final ColorScheme colors;
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    const onPhoto = Colors.white;
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: onPhoto.withAlpha(40),
              borderRadius: BorderRadius.circular(99),
              border: Border.all(color: onPhoto.withAlpha(70)),
            ),
            child: Text(
              localizations.homeEyebrow,
              style: const TextStyle(
                color: onPhoto,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            localizations.homeTagline,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              color: onPhoto,
              height: 1.12,
              letterSpacing: -0.4,
              shadows: const [Shadow(blurRadius: 12)],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            localizations.homeDescription,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: onPhoto.withAlpha(225),
            ),
          ),
          const SizedBox(height: 24),
          Semantics(
            button: true,
            label: localizations.searchHistoricalDestinationsSemantics,
            excludeSemantics: true,
            child: InkWell(
              onTap: onDiscover,
              borderRadius: BorderRadius.circular(18),
              child: Container(
                constraints: const BoxConstraints(minHeight: 56),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search_rounded),
                    const SizedBox(width: 12),
                    Expanded(child: Text(localizations.homeSearchPrompt)),
                    const Icon(Icons.arrow_forward_rounded),
                  ],
                ),
              ),
            ),
          ),
        ],
    );
  }
}

class _OfflineSheet extends StatelessWidget {
  const _OfflineSheet();

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(24, 6, 24, 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizations.offlineByDesign,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            Text(localizations.offlineCurrentCapabilities),
            const SizedBox(height: 12),
            Text(localizations.offlineFutureCapabilities),
          ],
        ),
      ),
    );
  }
}
