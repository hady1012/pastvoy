# PastVoy – Explore the Past. Experience History.

PastVoy is a Flutter mobile app for exploring historical sites. A visitor picks
a curated destination, opens an interactive 360° "Take Me Back" scene, listens
to narration with synchronized captions and a transcript, and can check the
sources and uncertainty of what is shown. The app works **fully offline**,
needs **no account**, and supports **English, Hebrew, Arabic and French** (RTL
included).

Course: **Smart Mobile App Development with AI** – Sprint 01
Team: **Hady Amasha** and **Reem Abbas**

> All destination content, panoramas and narration are clearly labelled
> demonstration content. They are not verified historical reconstructions.

---

## Team and feature ownership (Sprint 01)

| # | Feature | Owner | PRD | Main code |
|---|---|---|---|---|
| H1 | Saved destinations & offline access | Hady Amasha | [PRD](docs/prd/sprint-01/H1-saved-destinations.md) | `lib/features/discover/…saved_destinations_*` |
| H2 | Settings & accessibility (language, text size, reduce motion) | Hady Amasha | [PRD](docs/prd/sprint-01/H2-settings.md) | `lib/features/settings/` |
| H3 | Historical quiz per destination with best score | Hady Amasha | [PRD](docs/prd/sprint-01/H3-historical-quiz.md) | `lib/features/quiz/` |
| R1 | First-launch onboarding (replay from Settings) | Reem Abbas | [PRD](docs/prd/sprint-01/R1-onboarding.md) | `lib/features/onboarding/` |
| R2 | Personal visit notes (travel journal) | Reem Abbas | [PRD](docs/prd/sprint-01/R2-visit-notes.md) | `lib/features/visit_notes/` |
| R3 | Recently viewed destinations | Reem Abbas | [PRD](docs/prd/sprint-01/R3-recently-viewed.md) | `lib/features/recently_viewed/` |

Hady implemented the saved destinations, settings and accessibility controls, and historical quiz with controller and widget coverage.

Shared responsibilities: Hady – app architecture, integration, CI. Reem –
UX flows of the "Your journey" area and onboarding content. The full product
PRD is in [docs/PRODUCT_REQUIREMENTS.md](docs/PRODUCT_REQUIREMENTS.md).

## Features

**Core experience (built before Sprint 01)**

- Home → Discover → Destination details → Take Me Back navigation.
- Search, category and country filters.
- Interactive synthetic 360° panorama: drag, zoom, reset, static fallback.
- Two-period timeline that keeps camera direction when switching periods.
- Offline narration with play/pause/seek, synchronized captions and transcript.
- Content-pack integrity checks (paths, sizes, SHA-256) before anything loads.
- "Ask PastVoy": an offline, rule-based guide that answers only from bundled
  sources and refuses unsupported questions (it is **not** a live AI service).
- 8 declared languages. English, Hebrew, Arabic and French UI are complete.

**New in Sprint 01:** the six features in the table above.

## App flow

```
First launch → Onboarding (3 pages, skippable)
Home ─┬─ Discover → Destination details ─┬─ Take Me Back (360°, narration)
      │                                  ├─ Save / unsave (bookmark)
      │                                  ├─ Test your knowledge (quiz)
      │                                  └─ My visit notes (add / edit / delete)
      ├─ Saved destinations
      ├─ Settings (language, text size, reduce motion, replay intro)
      └─ Your journey (recently viewed + my visit notes)
```

## How to run

Requirements: Flutter **3.47.x** (stable, Dart 3.13+), Android Studio with an
Android emulator or an Android phone with USB debugging.

```bash
git clone https://github.com/hady1012/pastvoy.git
cd pastvoy/apps/flutter_mobile
flutter pub get --enforce-lockfile
flutter gen-l10n
dart run tool/normalize_arabic_l10n_bidi.dart
dart format lib/l10n/app_localizations_ar.dart
flutter run            # pick the emulator or phone
```

After any localization regeneration, rerun the Arabic normalization and formatting commands above. Then run the checks:

```bash
flutter analyze --no-pub
flutter test --no-pub           # unit + widget tests
```

The app needs no API keys, `.env` file or internet connection.

### Signing in (for grading)

The app opens with a sign-in screen. With the plain `flutter run` above, use
the course account:

| Username | Password |
|---|---|
| `Hady` | `1234` |

This account is a labelled demonstration for the course, not real access
control: only a PBKDF2 hash of the password is in the code, and it is checked
on the device. The owner's private build (`--dart-define=PASTVOY_AUTH_URL=…`
or `PASTVOY_DEMO_CREDENTIAL_HASH=…`, see
[docs/PASTVOY_AUTHENTICATION.md](docs/PASTVOY_AUTHENTICATION.md)) replaces the
course account automatically.

## Project structure

```
apps/flutter_mobile/          ← the Flutter app (this submission)
  lib/
    app/                      app shell, theme, feature wiring
    core/                     localization, storage, performance tracing
    features/
      discover/               destinations, search, details, saved destinations
      experience/             Take Me Back: panorama, narration, captions
      timeline/               historical period switching
      ai_guide/               offline "Ask PastVoy"
      settings/               Sprint 01 – H2
      quiz/                   Sprint 01 – H3
      onboarding/             Sprint 01 – R1
      visit_notes/            Sprint 01 – R2
      recently_viewed/        Sprint 01 – R3
      home/                   home screen and "Your journey" section
    l10n/                     ARB translation files (en, he, ar, fr, …)
  test/                       unit and widget tests
docs/prd/sprint-01/           one PRD per Sprint 01 feature
docs/                         product, architecture and verification records
```

Each feature follows the same layers: `domain` (models and logic),
`data` (local data sources) and `presentation` (controllers and widgets).
Controllers depend on a small `KeyValueStore` interface, so they are tested
with an in-memory store and real storage is used only in the running app.

`apps/mobile` (an early Expo prototype) and `services/api` (a FastAPI
experiment) are kept for history only. They are **not** part of the Flutter
app and are not needed to run it.

## Quality

- GitHub Actions runs formatting, `flutter analyze`, all tests and an Android
  debug build on every push to `main`
  (`.github/workflows/academic-flutter.yml`).
- A secret scan (gitleaks) runs on every push. No passwords or API keys are
  stored in the repository.
- All Sprint 01 data stays on the device (SharedPreferences). Nothing is sent
  to a server.

## Further documentation

- [Product requirements](docs/PRODUCT_REQUIREMENTS.md)
- [Architecture](docs/ARCHITECTURE.md) and [decisions](docs/DECISIONS.md)
- [Course MVP demo script](docs/COURSE_MVP_DEMO_SCRIPT.md)
- [Historical content policy](docs/HISTORICAL_CONTENT_POLICY.md)
