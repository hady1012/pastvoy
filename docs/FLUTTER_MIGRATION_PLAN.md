# Flutter Migration Plan

## Goal

Move TourGuy's intended mobile experience to Flutter incrementally without deleting or rewriting the Expo M1 feasibility record.

## Current state — M3

Implemented in `apps/flutter_mobile`:

- Material 3 design system and responsive phone layouts.
- Home, Discover, Site Details, and Take Me Back preview screens.
- Four bundled demonstration destinations with search, category, and country filters.
- Empty-search recovery, accessible labels, comfortable touch targets, and RTL-aware directional layout primitives.
- Fully offline initial browsing with no account, network, GPS, backend, or paid service.
- Focused widget tests for the complete browsing journey.
- Interactive cylindrical 360° viewer using the existing synthetic equirectangular fixture.
- Touch rotation, pinch/button zoom, reset, loading state, and static fallback.
- Bundled narration asset validation, WebVTT caption timeline, and full transcript foundation.
- Manifest schema, safe-path, required-kind, licensing, byte-length, and SHA-256 validation.

## Reused knowledge

- Product and historical-integrity rules from the repository documentation.
- The Expo feature boundaries and disclosure language.
- The synthetic panorama fixture was evaluated but is not represented as a real location and is not bundled into Flutter M2.

## Deliberately not migrated yet

- Audible narration playback and production audio lifecycle handling.
- Gyro controls and physical-device panorama performance qualification.
- Catalog API integration, downloads, accounts, maps, location, AI, or analytics.
- Any authentic historical narrative or licensed site imagery.

## Next gate

M4 should complete audible local narration playback, lifecycle/accessibility handling, and physical-device performance qualification. Authentic content production must remain blocked until source, review, and rights requirements are satisfied.
