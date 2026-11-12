# PastVoy Global Localization Plan

Verified: 2026-11-12
Foundation locales: English (`en`), Hebrew (`he`), Arabic (`ar`), French (`fr`), Spanish (`es`), German (`de`), Italian (`it`), Portuguese (`pt`)
Reference: [Flutter internationalization](https://docs.flutter.dev/ui/internationalization)

## Implemented foundation

- Flutter `gen_l10n` is configured with one ARB per foundation locale.
- `MaterialApp` uses Flutter localization delegates and automatic device-language fallback. English is the first fallback.
- A persistent locale controller stores only the selected language code with `SharedPreferencesAsync`; “device language” stores no override.
- The language selector is reachable from Home and the panorama experience, exposes semantic button/selected state, and switches Hebrew/Arabic to RTL.
- Unsupported or stale stored values safely fall back to the device locale.
- Changing locale while the panorama is open preserves camera orientation and the existing narration controller/widget state in automated testing.

## Honest coverage status

This is a **localization foundation, not a translated product**. Only the selector, its labels, and its coverage warning have draft translations. Most navigation, errors, historical text, dates, narration, captions, transcript, search data, and Ask PastVoy remain English. Every non-English selection shows a coverage warning. None of the draft strings has qualified linguistic or historical review.

The timeline fixture contains a few Arabic/Hebrew names, but presentation still resolves historical content in English. The only audio asset is English synthetic narration. No locale has a translated historical pack.

## Content and date architecture

- Move interface strings, semantics, tooltips, errors, loading states, plurals, and announcements into ARB resources incrementally.
- Keep historical content in versioned content packs keyed by BCP-47 locale, never in UI ARBs.
- Keep dates as structured era/year/range values with no-year-zero rules. Render BCE/CE terms only from reviewed locale-specific terminology.
- Give each period/locale explicit coverage: `available_reviewed`, `captions_only`, `transcript_only`, `fallback_locale`, or `unavailable`.
- Disclose an English fallback before playback; never label English audio as Arabic, Hebrew, or another language.
- Preserve stable ISO identifiers internally and localize only display names.

## Quality workflow

1. Freeze approved English source meaning and add translator context.
2. Use qualified native-language translators; use historical specialists for dates, period names, claims, and uncertainty.
3. Validate ARB keys, placeholders, plurals, bidi isolation, and completeness automatically.
4. Test every locale at phone/tablet widths, 1×/2× text, RTL/LTR, captions, transcript, and screen-reader order.
5. Record reviewer, locale, source revision, date, and approval status. English changes invalidate dependent approvals.

## Delivery gates

| Gate | Required evidence | Current status |
| --- | --- | --- |
| Foundation compiles and persists locale | Analyzer, unit/widget tests, restart test | Automated foundation PASS; real restart/device NOT EXECUTED |
| Full UI localization | 100% active UI keys and reviewed translations | NOT IMPLEMENTED |
| Search and date localization | Reviewed fixtures per locale | NOT IMPLEMENTED |
| Historical content localization | Rights-cleared pack, expert review, provenance | BLOCKED |
| Narration localization | Real reviewed audio/captions/transcript per locale | BLOCKED |
| Human accessibility/linguistic QA | TalkBack/VoiceOver and native reviewer reports | NOT EXECUTED |
