# M11 AI Historical Guide Verification Report

Date: 2026-11-10
Baseline: `67b7387e06cb5aefda7b7bab19f9f05bf59b7cbb`
Branch: `codex/m11-ai-guide-foundation`
Workspace: `C:\src\tourguy`

## Decision

**M11 GO for an internal, offline Android-emulator academic demonstration. NO-GO for live AI, authentic historical guidance, physical-device qualification, or production release.**

## Implemented

- Ask TourGuy is integrated into Take Me Back rather than exposed as an unrelated chatbot.
- The panel provides question input, four suggested questions, deterministic answers, source records, uncertainty notices, loading, empty, error, unsupported-question, and offline states.
- The visible disclosure says `OFFLINE DEMO · NOT LIVE AI`.
- Provider-neutral contracts separate presentation, knowledge storage, retrieval, validation, attribution, and a future server-only adapter boundary.
- Input validation rejects empty, oversized, and unsupported control-character input.
- The fixture contains no historical claim: source links identify bundled manifests and explicitly state that engineering metadata is not historical evidence.
- No dependency, API key, provider SDK, network call, personal-data collection, location access, or production AI was added.

## Automated verification

Final results are recorded after the complete quality-gate run:

- `dart format .`: PASS
- `flutter analyze`: PASS
- `flutter test`: PASS — 46/46
- `git diff --check`: PASS

Focused tests cover entry visibility, suggestions, loading, predefined offline answers, source attribution, uncertainty, safe unsupported-question handling, input validation, repository failure, semantics, RTL, and 2× text scaling. The complete pre-existing MVP suite remains part of the same run.

## Android emulator observations

Device: TourGuy Android emulator, Android 15 / API 35, `emulator-5554`.
Build: Flutter profile mode, incrementally built and installed successfully.

- PASS — Home → Discover → Petra → Take Me Back.
- PASS — synthetic panorama rendered without a blank surface.
- PASS — fictional period switched and the replacement panorama rendered.
- PASS — Ask TourGuy expanded inside the experience.
- PASS — a suggested question showed loading and then a source-linked answer.
- PASS — switching the timeline period cleared the prior question and answer before the new context was used.
- PASS — with emulator Wi-Fi and mobile data disabled, a second suggested question returned its bundled answer; networking was restored afterward.
- PASS — no startup crash or fatal Flutter/Android exception appeared in captured runtime logs.
- AUTOMATED-TEST ONLY — injected repository error state and retry control.
- AUTOMATED-TEST ONLY — unsupported free-text question entry, RTL, 2× scaling, and semantics assertions.
- NOT EXECUTED — live AI inference, physical Android, native iOS, TalkBack, and VoiceOver.

## Evidence

- `evidence/flutter-m11/screenshots/ask-tourguy-offline-answer.png`
- `evidence/flutter-m11/screenshots/ask-tourguy-network-disabled.png`
- `evidence/flutter-m11/screenshots/ask-tourguy-period-context-reset.png`
- `evidence/flutter-m11/logs/runtime-logcat.txt`
- `evidence/flutter-m11/logs/quality-gates.txt`
- `evidence/flutter-m11/logs/android-version.txt`
- `evidence/flutter-m11/logs/package-details.txt`
- `evidence/flutter-m11/logs/screenshot-sha256.txt`
- `evidence/flutter-m11/logs/offline-screenshot-sha256.txt`
- `evidence/flutter-m11/VERIFICATION.md`

Evidence is intentionally ignored by Git and is not part of the M11 source review.

## Course requirement status

No lecturer-issued rubric is present in the authorized repository. It is therefore **UNVERIFIED** whether the course requires live model inference, generated content, AI-powered interaction, on-device AI, or an external API. M11 must not be described as satisfying a generative-AI requirement.

## Remaining blockers

- Official AI course rubric is unavailable.
- No reviewed historical corpus or authentic answer is approved.
- Historical claims, expert review, and commercial rights remain blocked.
- No secure server, authentication, provider, structured live-response schema, rate limits, or spend controls exist.
- Physical Android, Mac/iOS, human assistive-technology, and production security/privacy qualification remain unexecuted.
