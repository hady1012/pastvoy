# Historical Timeline UX Foundation

M7 implements this behavior inside the existing Take Me Back screen using two synthetic engineering periods. It does not claim either reconstruction is historically authentic.

## Core journey

1. The user opens a historical site and its immersive experience.
2. A clearly labelled period control lists locally available experiences chronologically.
3. Each option announces an exact year, uncertain range, or named era using BCE/CE.
4. Selecting a period replaces the panorama while preserving yaw, pitch, and field of view.
5. The old panorama stays visible until replacement is ready. Failure keeps it and offers retry/static fallback.
6. Provenance, review status, uncertainty, sources, and rights remain reachable.

## Selection and comparison

- Phones use an accessible modal list or horizontal selector; larger layouts may add a slider. List selection remains available for precise assistive-technology use.
- Exact dates render as `50 CE`; ranges as `300 BCE–100 BCE`; uncertain dates add both “Circa” and an explanation. Named eras do not replace sortable dates when chronology is known.
- Switching retains viewing direction. Reset returns to the asset's documented starting orientation.
- A future compare mode may use a scrubber or side-by-side view, but must label both periods and avoid implying pixel-level certainty.

## Loading, failure, and memory behavior

- Announce loading without moving accessibility focus. Ignore/cancel stale results after rapid changes.
- Keep at most the displayed decoded panorama plus one pending decode. Release stale and replaced decodes promptly; offline files use a separate bounded cache.
- Missing/corrupt packs show fallback, identify the unavailable period, and offer verification/re-download only when policy permits.
- Never silently fall back to a different historical period.

## Accessibility, localization, and trust

- Controls expose name, date/range, selected state, availability, and confidence/review label in logical order.
- Touch targets are at least 48 logical pixels. Text scaling, contrast, reduced motion, keyboard/switch access, and RTL are gates.
- Localized names/narration are independent of chronology. BCE/CE language needs review for English, Arabic, and Hebrew.
- Labels distinguish verified evidence, expert-reviewed interpretation, unreviewed demonstration, and AI-generated speculative content.
- AI imagery is never labelled verified reality. Expert approval, citations, rights, and uncertainty are content gates.

## Phased delivery

1. M6: pure domain/controller contracts and automated tests — complete.
2. M7: synthetic two-period offline fixture and accessible integrated selector — emulator verified.
3. M8 candidate: harden cache/transition observability and complete physical Android plus Mac/iOS qualification.
4. Content pilot: only after one rights-cleared site is reviewed by qualified historians.
