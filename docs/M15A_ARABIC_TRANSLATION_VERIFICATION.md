# M15A.2 Arabic UI Translation Verification

Date: 2026-11-12
Hebrew baseline commit: `475ee0097ce1e108e3a38dc9369f22177cf85925`
Branch: `codex/m15a-multilingual-ui`
Status: uncommitted draft for review

## Coverage

The Arabic ARB contains all 132 user-interface messages from the English template. No Arabic UI key is missing and no English fallback remains for Arabic UI messages. `PastVoy` remains the product name. Mixed-direction occurrences of `PastVoy`, `GPS`, `SHA-256`, interpolated identifiers, dates, and numeric values use directional isolation where needed.

Historical destination data, period names and dates, predefined Ask PastVoy educational content, provenance records, WebVTT captions, transcript content, and English narration remain outside the UI catalog. Their English content is unchanged and must not be presented as Arabic historical-content or voice coverage.

## Terminology

- panorama: `بانوراما`;
- narration: `السرد`;
- captions: `التسميات التوضيحية`;
- transcript: `النص المكتوب`;
- historical uncertainty: `عدم اليقين التاريخي`;
- synthetic fixture: `نموذج اصطناعي`;
- offline: `بلا اتصال بالإنترنت` or `غير متصل`, according to context;
- Take Me Back: `أعِدني إلى الماضي`;
- Ask PastVoy: `اسأل PastVoy`.

These choices are a Modern Standard Arabic engineering draft and require native Arabic UX and accessibility review.

## ICU and placeholder validation

- English/Arabic message-key parity: 132 of 132.
- Missing Arabic keys: 0.
- Extra Arabic keys: 0.
- Placeholder names are compared for every message.
- Destination and validated-asset counts implement Arabic `zero`, `one`, `two`, `few`, `many`, and `other` forms.
- Automated rendering exercises counts 0, 1, 2, 3 or 5, 11, and 100.
- Exact reuse of English UI values is rejected except for the `PastVoy` product name.
- Flutter localization generation completes without an Arabic untranslated-message report.
- `tool/normalize_arabic_l10n_bidi.dart` converts raw generated bidi controls to explicit Dart Unicode escapes after `gen_l10n`; runtime text is unchanged and analyzer security diagnostics remain clean.

## RTL, accessibility, and layout

Automated widget coverage verifies Arabic RTL direction, translated semantics, dynamic announcements, Home and Discover on a 320×568 logical-pixel surface at 2× text scaling, timeline and narration RTL layouts, and panorama/narration state retention during an Arabic locale change.

The new small-screen test exposed a 55-pixel Home app-bar overflow. The wordmark now uses its icon-only compact presentation when title space is constrained while retaining the full semantic brand label. The corrected test passes without rendering exceptions.

Human TalkBack reading order, pronunciation, bidirectional text on a physical device, font fallback, and touch-target review remain **NOT EXECUTED**.

## Linguistic status

The Arabic UI catalog is complete but remains **DRAFT / HUMAN REVIEW REQUIRED**. Native reviewers must check tone, gender and number agreement, Arabic plural phrasing, terminology, punctuation, screen-reader speech, and regional comprehensibility in context.

Arabic historical content, search aliases, captions, transcript, and narration audio remain future work. No content pack, asset hash, VTT timing, audio file, application identifier, or signing configuration changed.

## Verification results

- `dart format --output=none --set-exit-if-changed .`: **PASS**, 47 files checked and 0 changed.
- `flutter analyze --no-pub`: **PASS**, no issues.
- `flutter test --no-pub`: **PASS**, 55 of 55 tests.
- `git diff --check`: **PASS**.
- Android emulator: **PASS** on `TourGuy_API_35`, Android 15/API 35, debug build.
- Emulator-observed Arabic UI: Home, language selection, Discover, destination details, Take Me Back, timeline labels, panorama controls, Ask PastVoy, narration controls, and transcript expansion.
- Emulator hierarchy showed RTL placement, Arabic semantic labels, isolated mixed-direction values, and no startup crash. No emulator text-scale setting was changed; 2× and 320×568 coverage is automated-widget evidence.
- The debug launch logged startup frame skips. This localization milestone did not perform or claim profile-mode performance qualification.
- Physical-device Arabic validation: **NOT EXECUTED**.

Arabic changes remain uncommitted for review.
