# M13/M14 Localization String Inventory

Audit date: 2026-11-12
Scope: active Flutter UI and bundled user-visible demonstration content. Imports, widget/test keys, trace event names, asset IDs, schema-validation diagnostics that never reach the UI, and internal enum values are excluded.

## M14 completion update

Every interface, accessibility, loading, safe error, control, disclosure, and dynamic-format string inventoried below is now represented by a stable English ARB key. Presentation-layer tests reject new hardcoded English phrases. The tables remain as the traceable extraction checklist; they no longer describe hardcoded presentation strings.

The following intentionally remain outside UI ARBs as content or diagnostics:

- destination names, locations, countries, periods, descriptions, and experience metadata;
- timeline/site names, named eras, structured BCE/CE ranges, uncertainty statements, review metadata, rights, and attribution;
- Ask PastVoy's predefined questions, educational answers, source titles, and uncertainty content;
- caption cues, transcript text, and narration audio;
- internal parser, integrity, trace, and controller diagnostics that are not shown directly to users.

Seven non-English locales retain their four existing draft foundation translations and use generated English fallback for the 128 newly extracted UI messages. No new translation is represented as reviewed.

## Home

| Category | Remaining strings |
| --- | --- |
| UI labels | `PastVoy`; `Featured destinations`; `View all`; `Discover historical destinations`; `EXPLORE AT YOUR PACE · NO SIGN-IN`; `Explore the Past. Experience History.`; `Where do you want to explore?`; `Offline by design` |
| Accessibility | `About offline access`; `PastVoy, Explore the Past. Experience History.`; `Search historical destinations` |
| Disclosure/marketing copy | `Discover places, understand their context, and preview how PastVoy can bring reviewed stories to life.`; both Offline sheet paragraphs describing bundled content and future maps/live AI/reconstructions |
| Dynamic values | Featured destination cards draw names, locations, countries, periods, summaries, experiences, and disclosures from the English destination repository |

## Discover

| Category | Remaining strings |
| --- | --- |
| UI labels | `Discover`; `Find your next story`; `Search destinations`; `Name or location`; `Clear search`; `Category`; `All`; `Country`; `All countries`; singular `destination`; plural `destinations`; `No destinations found`; `Try a different search or reset the filters.`; `Reset filters` |
| Disclosure | `Browse local demonstration profiles. Historical narratives are not yet approved for release.` |
| Dynamic values | Category and country labels plus result count; search currently matches English repository fields only |

## Destination cards and details

| Category | Remaining strings |
| --- | --- |
| UI labels | `Explore`; `DEMO CONTENT`; `About this profile`; `Available experiences`; `Take Me Back`; `ILLUSTRATED PLACEHOLDER` |
| Accessibility | `Demonstration content, not historically approved`; `Illustrated placeholder for {destination}` |
| Disclosure | `Demonstration profile: no claim-level sources, qualified historical review, or licensed imagery for this real site are included in the Course MVP.` |
| Dynamic/historical content | `{location}, {country}`, destination period/summary/disclaimer/experience labels. Repository values include Caesarea, Petra, Colosseum, Old City of Jerusalem, their locations/countries/periods, four summaries, the shared product-testing disclaimer, `Site overview`, and `Take Me Back preview` |

## Take Me Back and panorama

| Category | Remaining strings |
| --- | --- |
| UI labels | `Take Me Back`; `Validating offline content pack…`; `Static fallback`; `Retry validation`; `SYNTHETIC FIXTURE · INTERACTIVE 360°`; `Back to site details`; `Zoom out`; `Reset view`; `Zoom in`; `Interactive view`; `Loading verified offline panorama…` |
| Accessibility | `Static synthetic panorama fallback`; `Interactive synthetic 360 degree panorama. Drag to rotate and pinch to zoom.` |
| Loading/errors | content-pack failure paragraph; `The requested period could not load.`; `Interactive image unavailable`; `Use the accessible transcript and provenance details below.`; `Loading the bundled synthetic fixture…` |
| Instruction/disclosure | opened-from-real-site warning; static fallback active message; drag/pinch/zoom instruction with dynamic zoom; offline-availability paragraph |
| Dynamic values | manifest title/description/historical claim, destination name, zoom value, and loader error text |

## Historical timeline

| Category | Remaining strings |
| --- | --- |
| UI labels | `Select a fictional period`; `Selected`; `Loading`; `Not selected`; `Loading selected panorama…`; `Retry`; `Verified evidence`; `Expert-reviewed interpretation`; `Unreviewed synthetic demonstration`; `AI-generated synthetic fixture`; `Validated provenance` |
| Accessibility/announcements | `{period} selected. Panorama ready.`; `Could not load {period}. Previous panorama retained.`; `Loading selected fictional period panorama`; period semantic label/value |
| Disclosure | `Synthetic UI test values only. They are not archaeological dates or reconstructions.`; `Previous panorama retained.`; narration loading/unavailable notices |
| Dynamic/historical content | Presentation explicitly calls `resolve('en')`; named era, date label, confidence/review status, uncertainty disclosure/note, rights/license/attribution, pack and asset-count strings remain English or raw enum output |
| Bundled fixture | English site/period names, `Synthetic blue-grid state`, `Synthetic dusk-grid state`, fictional uncertainty text, synthetic/AI fixture disclosures, rights and attribution. Arabic/Hebrew names exist only for the site and two periods and are not currently resolved by UI locale |

## Narration, captions, and transcript

| Category | Remaining strings |
| --- | --- |
| UI labels | `Synthetic narration and captions`; `Loading verified local narration…`; `Hide transcript`; `Full transcript`; `Pause narration`; `Replay narration`; `Resume narration`; `Play narration` |
| Accessibility | `Narration position`; `{position} of {duration}`; `Current caption: {caption}`; `Back 5 seconds`; `Forward 5 seconds` |
| States/errors | `Narration complete.`; `No caption at this position.`; `Narration is unavailable.`; audio load/interruption/playback error messages |
| Disclosure | bundled offline engineering-audio paragraph |
| Audio transcript | Three English cues: synthetic engineering demonstration; not a real place/period/reconstruction; touch-look-around and Sources instruction. They are also the full transcript. Only `narration-en.wav` and `subtitles-en.vtt` exist |

## Ask PastVoy

| Category | Remaining strings |
| --- | --- |
| UI labels | `Ask PastVoy`; `OFFLINE DEMO · NOT LIVE AI`; `Open Ask PastVoy`; `Ask about this experience`; default question hint; `Suggested questions`; `Find offline answer`; `Try again`; `Offline guide answer`; `Unsupported question response`; `Offline answer`; `Historical uncertainty`; `Sources` |
| Accessibility/states | `Question for the offline PastVoy demonstration`; `Finding a source-linked offline answer`; `No guide answer selected yet` |
| Errors | enter-question, 240-character, unsupported-character, and generic offline-guide failure messages |
| Disclosure/content | panel explanation, empty-state explanation, four suggested questions, four predefined answers, their uncertainty notices, unsupported-answer/uncertainty text, source titles, and `Engineering metadata, not historical evidence` suffix |
| Dynamic values | source locator, answer support state, and current period/site context; matching is English-keyword-only |

## Cross-cutting errors and legal/disclosure text

- User-visible loader/audio/timeline/guide errors listed above require ARB messages with placeholders and translator context.
- Manifest and timeline parser diagnostics are currently internal, but must be separated into stable diagnostic codes and localized safe UI messages before remote packs exist.
- All synthetic-content, historical-uncertainty, offline, privacy, rights, AI, and commercial-use disclosures require legal/content-owner approval before translation; translators must not soften their meaning.
- Product name `PastVoy`, hashes, IDs, file paths, URLs, source locators, and license identifiers should remain isolated LTR tokens where appropriate rather than translated.

## Settings and language selector

There is no Settings screen. The language bottom sheet is the only preference UI. Its four generated messages exist in all eight ARBs, native language names are intentionally fixed self-names, and Cancel comes from Flutter `MaterialLocalizations`. These draft strings are not linguistically approved. No voice, speed, account, subscription, or billing setting exists.

## Next implementation sequence

1. **Completed in M14 — English extraction:** common shell, all active screens, safe errors, accessibility strings, disclosures, plurals, placeholders, and announcements use generated localization.
2. **P1 — Structured content localization:** add locale coverage metadata, locale-aware content resolution, reviewed date/BCE/CE formatting, and explicit content fallback disclosure. Update search aliases/indexing.
3. **P1 — Professional translation:** translate one screen group at a time into Hebrew/Arabic/French/Spanish/German/Italian/Portuguese, with native linguistic review and historical/legal review where applicable. Until approval, retain the coverage warning.
4. **P1 — QA:** add process-restart persistence, automated locale completeness, RTL/LTR, 2× text, panorama/narration continuity, and fallback tests; then physical TalkBack/VoiceOver and native-language device review.
5. **P2 — Audio:** add voice/speed UI only after real rights-cleared locale-specific audio, captions, transcript, manifest metadata, and verified fallback behavior exist.
