import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../discover/domain/destination.dart';
import '../data/bundled_content_pack_repository.dart';
import '../domain/content_manifest.dart';
import 'widgets/narration_panel.dart';
import 'widgets/panorama_viewer.dart';

class TakeMeBackScreen extends StatefulWidget {
  const TakeMeBackScreen({required this.destination, super.key});

  final Destination destination;

  @override
  State<TakeMeBackScreen> createState() => _TakeMeBackScreenState();
}

class _TakeMeBackScreenState extends State<TakeMeBackScreen> {
  late Future<ValidatedContentPack> _packFuture;

  @override
  void initState() {
    super.initState();
    _loadPack();
  }

  void _loadPack() {
    _packFuture = const BundledContentPackRepository().loadAndValidate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Take Me Back')),
      body: SafeArea(
        child: FutureBuilder<ValidatedContentPack>(
          future: _packFuture,
          builder: (context, snapshot) {
            return Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: switch (snapshot.connectionState) {
                    ConnectionState.waiting ||
                    ConnectionState.active => const _PackLoading(),
                    _ when snapshot.hasError => _PackFailure(
                      onRetry: () => setState(_loadPack),
                    ),
                    _ => _ExperienceContent(
                      destination: widget.destination,
                      pack: snapshot.requireData,
                    ),
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PackLoading extends StatelessWidget {
  const _PackLoading();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Validating offline content pack…'),
          ],
        ),
      ),
    );
  }
}

class _PackFailure extends StatelessWidget {
  const _PackFailure({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.broken_image_outlined, size: 48),
            const SizedBox(height: 12),
            Text(
              'Static fallback',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),
            const Text(
              'The verified synthetic content pack could not be loaded. No unvalidated panorama or narration data will be displayed.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry validation'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExperienceContent extends StatelessWidget {
  const _ExperienceContent({required this.destination, required this.pack});

  final Destination destination;
  final ValidatedContentPack pack;

  @override
  Widget build(BuildContext context) {
    final manifest = pack.manifest;
    final panorama = manifest.assetById('panorama-4k');
    final narration = manifest.assetByKind('narration');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.tertiaryContainer,
            borderRadius: BorderRadius.circular(99),
          ),
          child: const Text(
            'SYNTHETIC FIXTURE · INTERACTIVE 360°',
            key: Key('synthetic-fixture-label'),
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900),
          ),
        ),
        const SizedBox(height: 14),
        Text(manifest.title, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 8),
        Text(
          manifest.description,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 10),
        Text(
          'Opened from ${destination.name}, but this engineering fixture does not depict ${destination.name} or any real place.',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 20),
        PanoramaViewer(assetPath: pack.assetPath(panorama)),
        const SizedBox(height: 22),
        NarrationPanel(
          assetPath: pack.assetPath(narration),
          captions: pack.captions,
        ),
        const SizedBox(height: 18),
        _ProvenancePanel(manifest: manifest),
        const SizedBox(height: 18),
        const _OfflinePanel(),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_rounded),
            label: const Text('Back to site details'),
          ),
        ),
      ],
    );
  }
}

class _ProvenancePanel extends StatelessWidget {
  const _ProvenancePanel({required this.manifest});

  final ContentManifest manifest;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Validated provenance',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '${manifest.assets.length} bundled assets passed byte-length and SHA-256 checks.',
            ),
            const SizedBox(height: 8),
            Text(
              'Pack: ${manifest.packId} · Review status: ${manifest.reviewStatus}',
            ),
            Text('Evidence confidence: ${manifest.evidenceConfidence}'),
            Text('License: ${manifest.license.name}'),
            Text('Attribution: ${manifest.license.attribution}'),
            const SizedBox(height: 8),
            Text(
              manifest.historicalClaim,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}

class _OfflinePanel extends StatelessWidget {
  const _OfflinePanel();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.forest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.offline_bolt_rounded, color: Colors.white),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Available offline: panorama, fallback, narration, captions, transcript, and provenance metadata are bundled and integrity-checked before use.',
              style: TextStyle(color: Colors.white, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
