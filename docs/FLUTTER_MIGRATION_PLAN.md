# Flutter Migration Plan

## Goal

Move TourGuy's intended mobile experience to Flutter incrementally without deleting or rewriting the Expo M1 feasibility record.

## Current state — M6 engineering foundation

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
- Audible bundled narration using a maintained platform audio player.
- Play, pause, resume, ±5-second seek, slider seek, replay, completion, and clear load/playback errors.
- Speech audio focus, interruption handling, noisy-route pause, and lifecycle pause/conditional resume.
- Captions selected from the actual player position; transcript remains independent of playback.
- Fake-controller widget coverage for audio controls, position-driven cues, completion, failure, lifecycle, large text, and RTL.
- M5 qualification baseline preserved in local commit `b8cedd0aa1df49de9b8e5fcab280959f13822a59`.
- Additive generated iOS scaffold with an explicit Mac/Xcode readiness plan; no iOS build or runtime claim is made on Windows.
- Pure-Dart Historical Timeline models for sites, BCE/CE periods and uncertain ranges, reconstructions, provenance/review confidence, narration/captions, rights, and offline packs.
- UI-independent selection controller preserving camera state, rejecting invalid periods, cancelling stale loads, recovering from failures, and bounding decoded panorama replacement.
- Future UX and AI-guide architecture with source grounding, citations, uncertainty, privacy, injection defenses, localization, accessibility, and offline fallback.

## Reused knowledge

- Product and historical-integrity rules from the repository documentation.
- The Expo feature boundaries and disclosure language.
- The synthetic panorama fixture was evaluated but is not represented as a real location and is not bundled into Flutter M2.

## Deliberately not migrated yet

- Gyro controls and physical-device panorama performance qualification.
- Physical-device audio route, interruption, Bluetooth/headphone, thermal, and release/profile performance qualification.
- Native iOS build, playback, interruption, and accessibility qualification.
- User-facing Historical Timeline controls, authentic historical content, and period comparison.
- Catalog API integration, downloads, accounts, maps, location, AI, or analytics.
- Any authentic historical narrative or licensed site imagery.

## Next gate

M7 should prove the contracts with a synthetic, rights-clear two-period offline pack and an accessible timeline selector behind a development flag, without claiming historical authenticity. In parallel, use an authorized Mac/iPhone route for the first real iOS build and retain the existing physical-Android qualification blocker. Authentic content remains blocked until sources, review, uncertainty, and rights requirements are satisfied.
