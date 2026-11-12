# M15A.1 Hebrew UI Translation Verification

Date: 2026-11-12
Baseline: `d27daa3abe94ff24193e309332d3b688d2e50f71`
Branch: `codex/m15a-multilingual-ui`
Status: uncommitted draft for review

## Coverage

The Hebrew ARB has all 132 user-interface messages from the English template. No UI key is missing and no English fallback remains for Hebrew UI messages. `PastVoy` remains unchanged as the product name. `GPS` and `SHA-256` remain standard technical identifiers.

Historical destination records, period names, structured historical dates, Ask PastVoy educational answers, provenance records, captions, transcript content, and English narration audio remain outside the UI catalog. Their English fallback is unchanged and must not be interpreted as Hebrew historical-content coverage.

## Terminology decisions

- panorama: `פנורמה`, the standard modern Hebrew product term;
- narration: `קריינות`;
- captions: `כתוביות`;
- transcript: `תמליל`;
- provenance: `מקור התוכן` or `פרטי מקור`, depending on sentence context;
- historical uncertainty: `אי־ודאות היסטורית`;
- synthetic fixture: `הדגמה סינתטית`;
- offline: phrased as `ללא חיבור לאינטרנט` for clarity;
- Take Me Back: `קחו אותי לעבר`;
- Ask PastVoy: `שאלו את PastVoy`.

These choices are draft product terminology and require review by a native Hebrew UX editor and an accessibility reviewer.

## ICU and automated validation

- English/Hebrew message-key parity: 132 of 132.
- Missing Hebrew keys: 0.
- Placeholder names are compared for every message.
- Both plural messages are compiled by `gen_l10n` and exercised with zero, one, and multiple values.
- Dynamic narration-position text is rendered with both placeholders.
- Exact English-value reuse is rejected except for the product name and placeholder-only layout messages.
- The other six non-English catalogs retain their documented English fallback behavior.

## RTL and accessibility

Existing widget coverage verifies Hebrew RTL direction, accessible language selection, Home and Discover at 2× text scale, timeline wrapping at 2× text scale, narration controls in RTL, Ask PastVoy reflow, and semantic labels. Locale switching during the immersive experience retains panorama orientation and narration state.

No obvious Flutter overflow or rendering exception was reported by these widget tests. Human TalkBack reading order, pronunciation, real-device font rendering, bidirectional text around dynamic Latin values, and physical-device touch-target review were **NOT EXECUTED**.

## Linguistic status and remaining blockers

The catalog is a complete engineering draft, **HUMAN REVIEW REQUIRED**. It is not certified by a professional translator or native-language QA reviewer. Before release, review tone, grammatical gender, plural wording, tourism terminology, punctuation, and spoken screen-reader phrasing in context.

Multilingual historical content, Hebrew captions/transcript, Hebrew narration, localized search aliases, and expert-reviewed historical/legal terminology remain future work. No content-pack asset, narration file, VTT timing, integrity hash, application identifier, or platform configuration changed in this milestone.

## Quality gates

- `dart format --output=none --set-exit-if-changed .`: **PASS**, 46 files checked and 0 changed.
- `flutter analyze --no-pub`: **PASS**, no issues.
- `flutter test --no-pub`: **PASS**, 54 of 54 tests.
- `git diff --check`: **PASS**.

The milestone remains uncommitted for review.
