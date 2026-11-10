import 'package:flutter/material.dart';

import '../../domain/destination.dart';

class DestinationArtwork extends StatelessWidget {
  const DestinationArtwork({
    required this.destination,
    this.height = 180,
    super.key,
  });

  final Destination destination;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: 'Illustrated placeholder for ${destination.name}',
      excludeSemantics: true,
      child: Container(
        height: height,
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
            Center(
              child: Icon(destination.icon, size: 64, color: Colors.white),
            ),
            const PositionedDirectional(
              start: 14,
              bottom: 12,
              child: _PlaceholderLabel(),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceholderLabel extends StatelessWidget {
  const _PlaceholderLabel();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(120),
        borderRadius: BorderRadius.circular(99),
      ),
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Text(
          'ILLUSTRATED PLACEHOLDER',
          style: TextStyle(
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
