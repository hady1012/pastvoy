import 'package:flutter/material.dart';

import '../../../../core/media/network_media.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/destination.dart';

/// Header image for a destination: the openly licensed photo when one is
/// available and loads, otherwise the bundled illustrated artwork.
class DestinationArtwork extends StatelessWidget {
  const DestinationArtwork({
    required this.destination,
    this.height = 180,
    this.showCredit = true,
    this.showPlaceholderLabel = true,
    super.key,
  });

  final Destination destination;
  final double height;

  /// Shows the photographer and licence over the photo once it has loaded.
  final bool showCredit;

  /// Labels the offline illustration as a placeholder (off on cards).
  final bool showPlaceholderLabel;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final photo = NetworkMedia.enabled ? destination.photo : null;
    return Semantics(
      image: true,
      label: photo == null
          ? localizations.illustratedPlaceholderSemantics(destination.name)
          : localizations.destinationPhotoSemantics(destination.name),
      excludeSemantics: true,
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            _IllustratedArtwork(
              destination: destination,
              height: height,
              showLabel: photo == null && showPlaceholderLabel,
            ),
            if (photo != null) _Photo(photo: photo, showCredit: showCredit),
          ],
        ),
      ),
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.photo, required this.showCredit});

  final DestinationPhoto photo;
  final bool showCredit;

  /// Labels the offline illustration as a placeholder (off on cards).
  final bool showPlaceholderLabel;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      photo.imageUri.toString(),
      headers: NetworkMedia.headers,
      fit: BoxFit.cover,
      gaplessPlayback: true,
      errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        final loaded = frame != null || wasSynchronouslyLoaded;
        return AnimatedOpacity(
          opacity: loaded ? 1 : 0,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOut,
          child: Stack(
            fit: StackFit.expand,
            children: [
              child,
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0, 0.45, 1],
                    colors: [
                      Color(0x33000000),
                      Color(0x00000000),
                      Color(0x8C000000),
                    ],
                  ),
                ),
              ),
              if (showCredit && loaded)
                PositionedDirectional(
                  end: 10,
                  bottom: 8,
                  start: 10,
                  child: Text(
                    photo.credit,
                    textAlign: TextAlign.end,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xDDFFFFFF),
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      shadows: [Shadow(blurRadius: 4)],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _IllustratedArtwork extends StatelessWidget {
  const _IllustratedArtwork({
    required this.destination,
    required this.height,
    required this.showLabel,
  });

  final Destination destination;
  final double height;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [destination.accent, destination.accent.withAlpha(165)],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          PositionedDirectional(
            end: -22,
            bottom: -32,
            child: Icon(
              destination.icon,
              size: height * 0.9,
              color: Colors.white.withAlpha(32),
            ),
          ),
          Center(child: Icon(destination.icon, size: 64, color: Colors.white)),
          if (showLabel)
            PositionedDirectional(
              start: 14,
              bottom: 12,
              child: _PlaceholderLabel(
                label: localizations.illustratedPlaceholder,
              ),
            ),
        ],
      ),
    );
  }
}

class _PlaceholderLabel extends StatelessWidget {
  const _PlaceholderLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(120),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.8,
          ),
        ),
      ),
    );
  }
}

/// Small frosted pill drawn over photos (360° badge, country).
class PhotoPill extends StatelessWidget {
  const PhotoPill({required this.label, this.icon, super.key});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(110),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: Colors.white.withAlpha(60)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: Colors.white),
              const SizedBox(width: 5),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
