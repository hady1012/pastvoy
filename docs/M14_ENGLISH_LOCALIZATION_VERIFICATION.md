# M14 English Localization Verification

Date: 2026-11-12
Baseline: `1bf9f36e5bdaae4681275fb3510a9369ee8739ce`
Branch: `codex/m14-english-ui-localization`
Status: uncommitted for review

## Implemented scope

The English template contains 132 UI messages. M14 extracted active interface text from Home, Discover, Destination Details, Take Me Back, panorama controls, timeline controls, narration, transcript controls, Ask PastVoy, loading/error states, accessibility semantics, announcements, disclosures, result plurals, and dynamic messages.

Dynamic messages use named placeholders with metadata. Destination result counts and validated-asset counts use ICU plurals. Raw controller/parser/audio error details are no longer surfaced as UI copy; localized safe messages are presented while internal diagnostics remain available to engineering code.

## Content boundary

The following are intentionally not UI localization resources:

- destination catalog records and country/place names;
- historical site/period names, named eras, BCE/CE model output, uncertainty, claims, review status, rights, and attribution;
- synthetic manifest title/description and provenance content;
- predefined Ask PastVoy questions, source-backed educational answers, uncertainty notices, and source titles;
- WebVTT captions, full transcript text, and `narration-en.wav`.

These require locale-specific content-pack coverage, qualified historical/editorial review, rights review, and explicit fallback metadata rather than UI translation.

## Fallback and supported locales

Supported declarations remain `en`, `he`, `ar`, `fr`, `es`, `de`, `it`, and `pt`. The seven non-English ARBs still contain only the original four unreviewed foundation drafts. Flutter generated classes use English fallback for the 128 new messages. The in-app coverage banner remains visible outside English. No machine-generated translation was added or labelled complete.

## Automated verification

- `dart format --output=none --set-exit-if-changed .`: PASS, 46 files and zero changes.
- `flutter analyze --no-pub`: PASS, no issues.
- `flutter test --no-pub`: PASS, 53/53 tests.
- `git diff --check`: PASS.
- English ARB has at least 130 messages and every declared placeholder occurs in its ICU message.
- Each non-English ARB contains exactly the four original foundation keys.
- Hebrew retains its draft selector text while new Home/error messages resolve to English.
- English plurals and representative dynamic placeholders render correctly.
- A presentation-source scan rejects hardcoded English phrases.
- Existing RTL/LTR, locale selector, panorama-camera continuity, narration-controller continuity, navigation, timeline, audio, guide, and offline-content tests remain in the suite.

## Accessibility findings

Semantics labels, tooltips, live-region text, panorama instructions, narration position/caption values, guide state, and timeline announcements now resolve through localization. Directional layout and existing semantic ordering were not changed. Human TalkBack/VoiceOver and native-language pronunciation review remain **NOT EXECUTED**.

## Remaining gates

1. Professional translation of 128 fallback messages in each target locale.
2. Native linguistic review plus historical/legal review of disclosures and terminology.
3. Locale-aware structured content, country/search aliases, and reviewed BCE/CE/date formatting.
4. Content-pack locale coverage and visible audio/caption/transcript fallback status.
5. Real process-restart persistence and physical Android/iOS accessibility verification.

No M14 claim extends to translated historical content, multilingual narration, production readiness, physical-device qualification, or store readiness.
