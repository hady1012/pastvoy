# TourGuy Flutter Mobile

TourGuy's Flutter application preserves the verified M2 browsing MVP and M3 panorama while adding the scoped M4 offline narration foundation.

## Implemented journey

Home → Discover → Site Details → Take Me Back → synthetic interactive panorama

- Material 3 theme and responsive phone layouts.
- Four bundled demonstration destinations.
- Search plus category and country filters.
- Reusable destination cards and illustrated placeholder artwork.
- Accessible navigation, semantic labels, large touch targets, and empty states.
- Touch rotation, pinch/button zoom, reset, and static panorama fallback.
- Bundled audible narration with play, pause, resume, seek, replay, completion, lifecycle handling, and Android speech audio focus.
- WebVTT captions synchronized to the actual audio position plus an independently available full transcript.
- Offline manifest, safe-path, byte-length, SHA-256, license, and provenance validation.
- No login, network, backend, GPS, cloud account, or paid service requirement.

All destination profiles, visuals, and narration remain demonstration content. The panorama and voice track are procedural engineering fixtures that depict or describe no real place or period. Licensed site imagery, reviewed historical reconstruction, maps, and AI guidance are not implemented. Android-emulator behavior is verified; physical Android and iOS behavior are not.

## Run and verify

```powershell
flutter pub get
dart format .
flutter analyze
flutter test
flutter run
```

The Flutter SDK path for this workspace is recorded in `.vscode/settings.json`.

See `../../docs/FLUTTER_MIGRATION_PLAN.md` and `../../docs/M4_VERIFICATION_REPORT.md` for scope, evidence, and next steps.
