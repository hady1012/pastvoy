import 'package:flutter/material.dart';

import '../../../core/localization/language_selector.dart';
import '../../discover/data/local_destination_repository.dart';
import '../../discover/domain/destination.dart';
import '../../discover/presentation/destination_details_screen.dart';
import '../../discover/presentation/discover_screen.dart';
import '../../discover/presentation/widgets/destination_card.dart';
import '../../experience/data/bundled_content_pack_repository.dart';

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

  @override
  Widget build(BuildContext context) {
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    final destinationCardExtent =
        360.0 + ((textScale - 1).clamp(0.0, 1.0) * 120);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const _Wordmark(),
        actions: [
          const LanguageSelectorButton(),
          IconButton(
            tooltip: 'About offline access',
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              showDragHandle: true,
              builder: (_) => const _OfflineSheet(),
            ),
            icon: const Icon(Icons.offline_bolt_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: LanguageCoverageNotice()),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 18, 20, 28),
              child: _Hero(onDiscover: () => _openDiscover(context)),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Featured destinations',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  TextButton(
                    onPressed: () => _openDiscover(context),
                    child: const Text('View all'),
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
                return SliverGrid.builder(
                  itemCount: repository.featured.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    mainAxisExtent: destinationCardExtent,
                  ),
                  itemBuilder: (context, index) {
                    final destination = repository.featured[index];
                    return DestinationCard(
                      destination: destination,
                      onTap: () => _openDetails(context, destination),
                    );
                  },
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
                label: const Text('Discover historical destinations'),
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
    return Semantics(
      label: 'PastVoy, Explore the Past. Experience History.',
      header: true,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.travel_explore_rounded,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 9),
          const Text('PastVoy', style: TextStyle(fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.onDiscover});

  final VoidCallback onDiscover;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: colors.primary,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: colors.onPrimary.withAlpha(28),
              borderRadius: BorderRadius.circular(99),
            ),
            child: Text(
              'EXPLORE AT YOUR PACE · NO SIGN-IN',
              style: TextStyle(
                color: colors.onPrimary,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Explore the Past. Experience History.',
            style: Theme.of(context).textTheme.displaySmall
                ?.copyWith(color: colors.onPrimary),
          ),
          const SizedBox(height: 12),
          Text(
            'Discover places, understand their context, and preview how PastVoy can bring reviewed stories to life.',
            style: Theme.of(context).textTheme.bodyLarge
                ?.copyWith(color: colors.onPrimary.withAlpha(220)),
          ),
          const SizedBox(height: 24),
          Semantics(
            button: true,
            label: 'Search historical destinations',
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
                child: const Row(
                  children: [
                    Icon(Icons.search_rounded),
                    SizedBox(width: 12),
                    Expanded(child: Text('Where do you want to explore?')),
                    Icon(Icons.arrow_forward_rounded),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OfflineSheet extends StatelessWidget {
  const _OfflineSheet();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(24, 6, 24, 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Offline by design',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            const Text(
              'Destination profiles, interactive synthetic panoramas, narration, captions, transcripts, and provenance details are bundled in this Course MVP. No login, GPS, cloud account, or network request is required.',
            ),
            const SizedBox(height: 12),
            const Text(
              'Maps, downloaded content packs, live AI guidance, and historically reviewed reconstructions are future work and are not available in this build.',
            ),
          ],
        ),
      ),
    );
  }
}
