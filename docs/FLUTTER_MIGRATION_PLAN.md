# Flutter Migration Plan

## Goal

Move TourGuy's intended mobile experience to Flutter incrementally without deleting or rewriting the Expo M1 feasibility record.

## Current state — M2

Implemented in `apps/flutter_mobile`:

- Material 3 design system and responsive phone layouts.
- Home, Discover, Site Details, and Take Me Back preview screens.
- Four bundled demonstration destinations with search, category, and country filters.
- Empty-search recovery, accessible labels, comfortable touch targets, and RTL-aware directional layout primitives.
- Fully offline initial browsing with no account, network, GPS, backend, or paid service.
- Focused widget tests for the complete browsing journey.

## Reused knowledge

- Product and historical-integrity rules from the repository documentation.
- The Expo feature boundaries and disclosure language.
- The synthetic panorama fixture was evaluated but is not represented as a real location and is not bundled into Flutter M2.

## Deliberately not migrated yet

- Interactive 360° panorama rendering.
- Narration, synchronized captions, gyro controls, and static panorama fallback.
- Immutable content-pack parsing and integrity validation.
- Catalog API integration, downloads, accounts, maps, location, AI, or analytics.
- Any authentic historical narrative or licensed site imagery.

## Next gate

M3 should select and benchmark a maintained Flutter panorama approach using only the existing synthetic fixture. It must preserve a static accessible fallback and must not begin authentic content production until source, review, and rights requirements are satisfied.
