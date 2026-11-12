import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import '../../../core/localization/language_selector.dart';
import '../../../core/theme/app_theme.dart';
import '../../ai_guide/data/offline_historical_guide_repository.dart';
import '../../ai_guide/domain/historical_guide.dart';
import '../../ai_guide/presentation/ask_tourguy_panel.dart';
import '../../discover/domain/destination.dart';
import '../../timeline/data/bundle_panorama_transition_loader.dart';
import '../../timeline/domain/historical_timeline_models.dart';
import '../../timeline/domain/timeline_selection_controller.dart';
import '../data/bundled_content_pack_repository.dart';
import '../domain/content_manifest.dart';
import 'widgets/narration_panel.dart';
import 'widgets/panorama_viewer.dart';

class TakeMeBackScreen extends StatefulWidget {
  const TakeMeBackScreen({
    required this.destination,
    this.panoramaLoader,
    this.validatedPack,
    this.guideRepository = const OfflineHistoricalGuideRepository(),
    super.key,
  });

  final Destination destination;
  final PanoramaTransitionLoader? panoramaLoader;
  final ValidatedContentPack? validatedPack;
  final HistoricalGuideRepository guideRepository;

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
    _packFuture = widget.validatedPack == null
        ? const BundledContentPackRepository().loadAndValidate()
        : Future.value(widget.validatedPack!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Take Me Back'),
        actions: const [LanguageSelectorButton(), SizedBox(width: 8)],
      ),
      body: SafeArea(
        child: Column(
          children: [
            const LanguageCoverageNotice(),
            Expanded(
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
                            panoramaLoader: widget.panoramaLoader,
                            guideRepository: widget.guideRepository,
                          ),
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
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

class _ExperienceContent extends StatefulWidget {
  const _ExperienceContent({
    required this.destination,
    required this.pack,
    required this.panoramaLoader,
    required this.guideRepository,
  });

  final Destination destination;
  final ValidatedContentPack pack;
  final PanoramaTransitionLoader? panoramaLoader;
  final HistoricalGuideRepository guideRepository;

  @override
  State<_ExperienceContent> createState() => _ExperienceContentState();
}

class _ExperienceContentState extends State<_ExperienceContent> {
  late final TimelineSelectionController _timelineController;
  late String _requestedPeriodId;

  HistoricalSite get _site => widget.pack.timeline.site;

  @override
  void initState() {
    super.initState();
    final initialPeriod = _site.orderedPeriods.first;
    _requestedPeriodId = initialPeriod.id;
    _timelineController = TimelineSelectionController(
      site: _site,
      loader: widget.panoramaLoader ?? const BundlePanoramaTransitionLoader(),
      initialCamera: const CameraOrientation(
        yawDegrees: 28.8,
        pitchDegrees: 0,
        fieldOfViewDegrees: 75,
      ),
    );
    unawaited(_settleSelection(initialPeriod.id));
  }

  Future<void> _settleSelection(String periodId) async {
    await _timelineController.selectPeriod(periodId);
    if (!mounted) return;
    if (_requestedPeriodId != periodId) return;
    setState(() {});
    final selected = _timelineController.state.selectedPeriodId == periodId;
    final period = _site.periods.firstWhere((value) => value.id == periodId);
    SemanticsService.sendAnnouncement(
      View.of(context),
      selected
          ? '${period.name.resolve('en')} selected. Panorama ready.'
          : 'Could not load ${period.name.resolve('en')}. Previous panorama retained.',
      Directionality.of(context),
    );
  }

  void _selectPeriod(String periodId) {
    if (_timelineController.state.status == TimelineTransitionStatus.idle &&
        _timelineController.state.selectedPeriodId == periodId) {
      return;
    }
    setState(() => _requestedPeriodId = periodId);
    unawaited(_settleSelection(periodId));
  }

  void _updateCamera(CameraOrientation orientation) {
    _timelineController.updateCamera(orientation);
  }

  void _commitCameraInteraction() => setState(() {});

  @override
  void dispose() {
    unawaited(_timelineController.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pack = widget.pack;
    final manifest = pack.manifest;
    final state = _timelineController.state;
    final selectedPeriodId = state.selectedPeriodId;
    final selectedPeriod = selectedPeriodId == null
        ? null
        : _site.periods.firstWhere((value) => value.id == selectedPeriodId);
    final selectedExperience = selectedPeriodId == null
        ? null
        : _site.reconstructionFor(selectedPeriodId);
    final loadedHandle = _timelineController.currentPanorama?.handle;
    final loadedPanorama = _timelineController.currentPanorama;
    final image = loadedHandle is ui.Image ? loadedHandle : null;
    final isLoading = state.status == TimelineTransitionStatus.loading;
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
          'Opened from ${widget.destination.name}, but this engineering fixture does not depict ${widget.destination.name} or any real place.',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 20),
        _TimelineSelector(
          site: _site,
          selectedPeriodId: selectedPeriodId,
          requestedPeriodId: _requestedPeriodId,
          isLoading: isLoading,
          onSelected: _selectPeriod,
        ),
        const SizedBox(height: 16),
        if (state.status == TimelineTransitionStatus.failed) ...[
          _TimelineFailure(
            message:
                state.errorMessage ?? 'The requested period could not load.',
            onRetry: () => _selectPeriod(_requestedPeriodId),
          ),
          const SizedBox(height: 12),
        ],
        if (image != null || state.status == TimelineTransitionStatus.failed)
          PanoramaViewer(
            image: image,
            traceAssetId: loadedPanorama?.assetId,
            traceCorrelationId: loadedPanorama?.correlationId,
            loadError: state.status == TimelineTransitionStatus.failed
                ? state.errorMessage
                : null,
            orientation: state.camera,
            onOrientationChanged: _updateCamera,
            onInteractionEnd: _commitCameraInteraction,
          )
        else
          const _PanoramaInitialLoading(),
        if (selectedPeriod != null && selectedExperience != null) ...[
          const SizedBox(height: 14),
          _PeriodDisclosure(
            period: selectedPeriod,
            experience: selectedExperience,
          ),
        ],
        const SizedBox(height: 18),
        AskTourGuyPanel(
          siteId: _site.id,
          periodId: selectedPeriodId,
          repository: widget.guideRepository,
        ),
        const SizedBox(height: 22),
        if (isLoading)
          const _NarrationUnavailable(
            message: 'Narration paused while the next fictional period loads.',
          )
        else if (selectedPeriodId != null &&
            pack.timeline.hasNarration(selectedPeriodId))
          NarrationPanel(
            key: ValueKey('narration-$selectedPeriodId'),
            assetPath: selectedExperience!.narrationTracks.first.path,
            captions: pack.captions,
            tracePeriodId: selectedPeriodId,
          )
        else
          const _NarrationUnavailable(
            message: 'Narration is not available for this fictional period. The visual and disclosure remain available offline.',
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

class _TimelineSelector extends StatelessWidget {
  const _TimelineSelector({
    required this.site,
    required this.selectedPeriodId,
    required this.requestedPeriodId,
    required this.isLoading,
    required this.onSelected,
  });

  final HistoricalSite site;
  final String? selectedPeriodId;
  final String requestedPeriodId;
  final bool isLoading;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Card(
      key: const Key('timeline-selector'),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select a fictional period',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            const Text(
              'Synthetic UI test values only. They are not archaeological dates or reconstructions.',
            ),
            if (isLoading) ...[
              const SizedBox(height: 12),
              Semantics(
                liveRegion: true,
                label: 'Loading selected fictional period panorama',
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LinearProgressIndicator(key: Key('timeline-loading')),
                    SizedBox(height: 6),
                    Text('Loading selected panorama…'),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final period in site.orderedPeriods)
                  Semantics(
                    button: true,
                    selected: selectedPeriodId == period.id,
                    label:
                        '${period.name.resolve('en')}, ${period.dateRange?.label}, ${period.namedEra}',
                    value: selectedPeriodId == period.id
                        ? 'Selected'
                        : isLoading && requestedPeriodId == period.id
                        ? 'Loading'
                        : 'Not selected',
                    excludeSemantics: true,
                    child: ChoiceChip(
                      key: Key('timeline-period-${period.id}'),
                      selected: selectedPeriodId == period.id,
                      onSelected: isLoading && requestedPeriodId == period.id
                          ? null
                          : (_) => onSelected(period.id),
                      label: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            period.name.resolve('en'),
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            period.dateRange?.label ?? period.namedEra ?? '',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PanoramaInitialLoading extends StatelessWidget {
  const _PanoramaInitialLoading();

  @override
  Widget build(BuildContext context) {
    return const AspectRatio(
      aspectRatio: 16 / 10,
      child: Card(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 12),
              Text('Loading validated fictional panorama…'),
            ],
          ),
        ),
      ),
    );
  }
}

class _TimelineFailure extends StatelessWidget {
  const _TimelineFailure({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Card(
        color: Theme.of(context).colorScheme.errorContainer,
        child: Padding(
          padding: const EdgeInsetsDirectional.all(16),
          child: Row(
            children: [
              const Icon(Icons.warning_amber_rounded),
              const SizedBox(width: 12),
              Expanded(child: Text('$message Previous panorama retained.')),
              TextButton(onPressed: onRetry, child: const Text('Retry')),
            ],
          ),
        ),
      ),
    );
  }
}

class _PeriodDisclosure extends StatelessWidget {
  const _PeriodDisclosure({required this.period, required this.experience});

  final HistoricalPeriod period;
  final ReconstructionExperience experience;

  @override
  Widget build(BuildContext context) {
    final confidence = switch (experience.review.confidence) {
      HistoricalConfidence.verifiedEvidence => 'Verified evidence',
      HistoricalConfidence.expertReviewedInterpretation =>
        'Expert-reviewed interpretation',
      HistoricalConfidence.unreviewedDemonstration =>
        'Unreviewed synthetic demonstration',
      HistoricalConfidence.aiGeneratedSpeculative =>
        'AI-generated synthetic fixture',
    };
    return Semantics(
      liveRegion: true,
      child: Container(
        key: const Key('timeline-period-disclosure'),
        width: double.infinity,
        padding: const EdgeInsetsDirectional.all(14),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondaryContainer,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${period.name.resolve('en')} · ${period.dateRange?.label}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(period.namedEra ?? ''),
            const SizedBox(height: 6),
            Text('$confidence · ${experience.review.status.name}'),
            Text(experience.review.uncertaintyDisclosure),
            if (period.dateRange?.uncertaintyNote != null)
              Text(period.dateRange!.uncertaintyNote!),
          ],
        ),
      ),
    );
  }
}

class _NarrationUnavailable extends StatelessWidget {
  const _NarrationUnavailable({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      key: const Key('narration-unavailable'),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(18),
        child: Row(
          children: [
            const Icon(Icons.volume_off_outlined),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
      ),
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
