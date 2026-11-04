# TourGuy Flutter Mobile

TourGuy's Flutter M2 application provides a production-minded offline browsing MVP.

## Implemented journey

Home → Discover → Site Details → Take Me Back preview

- Material 3 theme and responsive phone layouts.
- Four bundled demonstration destinations.
- Search plus category and country filters.
- Reusable destination cards and illustrated placeholder artwork.
- Accessible navigation, semantic labels, large touch targets, and empty states.
- No login, network, backend, GPS, cloud account, or paid service requirement.

All destination profiles are demonstration content. Historical narratives, licensed site imagery, interactive 360° viewing, narration, captions, maps, and AI guidance are not included in M2.

## Run and verify

```powershell
flutter pub get
dart format .
flutter analyze
flutter test
flutter run
```

The Flutter SDK path for this workspace is recorded in `.vscode/settings.json`.

See `../../docs/FLUTTER_MIGRATION_PLAN.md` and `../../docs/M2_IMPLEMENTATION_CHECKLIST.md` for scope and next steps.
