# M15A.3 French UI Translation Verification

Date: 2026-11-12
Arabic baseline commit: `baf99386c17ffad9282251e6359e2b1f13e4e031`
Branch: `codex/m15a-multilingual-ui`
Status: verified translation draft; human review required

## Coverage

The French ARB contains all 132 user-interface messages from the English template. No French UI key is missing and no unintended English fallback remains. `PastVoy` remains unchanged as the product name. Identical terms such as `Architecture`, `Sources`, and placeholder-only message structures are valid French rather than untranslated gaps.

Historical destination records, period names and structured dates, predefined Ask PastVoy educational answers, provenance records, WebVTT captions, transcript content, and English narration remain outside the UI catalog. Their English content is unchanged and must not be presented as French historical-content or voice coverage.

## Terminology

- panorama: `panorama`;
- narration: `narration`;
- captions: `sous-titres`;
- transcript: `transcription`;
- historical uncertainty: `incertitude historique`;
- synthetic fixture: `échantillon synthétique`;
- offline: `hors ligne`;
- Take Me Back: `Remonter le temps`;
- Ask PastVoy: `Demander à PastVoy`;
- provenance: `provenance` or `informations de provenance`, according to context.

French punctuation uses typographic apostrophes and narrow no-break spaces before relevant question marks and colons. These choices are a neutral international-French engineering draft and require native UX review.

## ICU and placeholder validation

- English/French message-key parity: 132 of 132.
- Missing French keys: 0.
- Extra French keys: 0.
- Placeholder names are compared for every message.
- Destination and validated-resource counts exercise explicit zero, singular, and plural wording.
- Dynamic narration positions and disclosure values retain their original argument names and types.
- Flutter localization generation completes without reporting untranslated French messages.
- Exact English-value reuse is rejected except for the product name, shared French terms, and placeholder-only structures.

## Responsive layout and accessibility

Automated widget coverage exercises French LTR direction, translated semantics, Home and Discover on a 320×568 logical-pixel surface at 2× text scaling, long labels, plural result counts, and panorama/narration state retention after switching from Arabic to French.

The compact test identified one genuine large-text issue: the
featured-destinations header allowed `Tout afficher` to take 381 pixels inside
a 280-pixel row. The action is now a flexible row child whose label can wrap
without changing the established destination-card geometry. The existing
Arabic 2×-text regression test also passes, and standard layouts, actions, and
semantic labels are preserved.

Human TalkBack/VoiceOver pronunciation, native French screen-reader phrasing, physical-device font rendering, and touch-target review remain **NOT EXECUTED**.

## Linguistic status

The French UI catalog is complete but remains **DRAFT / HUMAN REVIEW REQUIRED**. A native French UX reviewer must confirm tone, regional neutrality, grammatical agreement, tourism vocabulary, accessibility phrasing, and the distinction between translated interface text and English historical content.

French historical content, localized search aliases, captions, transcript, and narration audio remain future work. No content pack, asset hash, VTT timing, audio file, application identifier, signing configuration, or other language catalog changed.

## Verification results

- `flutter gen-l10n`: **PASS**; French generated source was refreshed and no
  French message was reported untranslated.
- `dart format --output=none --set-exit-if-changed .`: **PASS**; 47 files
  checked, 0 changes required.
- `flutter analyze --no-pub`: **PASS**; no issues found.
- `flutter test --no-pub`: **PASS**; 57 of 57 tests passed.
- `git diff --check`: **PASS**.
- French Android-emulator walkthrough: **NOT EXECUTED**. French Home,
  Discover, accessibility semantics, compact layout, 2× text scaling, locale
  direction, and panorama/narration continuity were exercised by widget tests;
  these results are not a substitute for physical-device or human linguistic
  review.

The verified French engineering draft is suitable for local baseline
preservation. It is not approved as a professionally reviewed translation.
