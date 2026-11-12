# M13 Localization and Voice Plan

Date: 2026-11-12
Scope: safe foundation and future design; no translated historical pack or alternate voice is claimed.

## Language implementation

PastVoy now declares `en`, `he`, `ar`, `fr`, `es`, `de`, `it`, and `pt` through Flutter `gen_l10n`. The app follows the device language when no preference exists and persists an explicit language code locally with `SharedPreferencesAsync`. Hebrew and Arabic use Flutter's RTL direction. Unsupported stored values return to device fallback.

The selector is accessible from Home and Take Me Back, has semantic selected states and 48dp rows, and shows native language names. Non-English use displays a permanent coverage notice. M14 extracted the complete active English interface into 132 generated messages. Only the original four foundation messages have draft non-English values; the other 128 messages use explicit generated English fallback. Historical content remains separate. The drafts are **unreviewed placeholders**.

## Remaining localization work

- Obtain professional translation and review for the 128 English-fallback messages in each non-English locale.
- Add reviewed localized search aliases and structured historical date formatting.
- Add per-locale content coverage to manifests and validate fallback disclosure.
- Add platform locale declarations for iOS during the Mac/Xcode handoff.
- Run native linguistic review, TalkBack/VoiceOver, 2× text, and representative-device testing for every locale.

## Actual voice inventory

Exactly one bundled narration asset exists: synthetic English `narration-en.wav`, with English captions/transcript. The second fictional period intentionally has no narration. There are no alternate speakers, multilingual recordings, premium voices, or cloud TTS. Therefore M13 adds **no voice selector** and makes no voice-availability claim.

## Future preference model

Store preferences independently from entitlements:

- preferred locale (nullable = device language);
- narrator voice ID per locale (nullable = reviewed default);
- speed from an approved accessible set such as 0.75×, 1×, 1.25×, 1.5×;
- captions/transcript preferences.

Each content pack should map `(period, locale)` to reviewed audio, caption, and transcript asset IDs plus duration/hash/rights/reviewer metadata. A voice option appears only when a real validated offline asset exists. Missing selections fall back visibly to the locale default, then a disclosed fallback locale, then no audio.

## Playback rules

- Speed changes retain current position and caption timebase; captions follow media position, not wall-clock time.
- Voice changes pause, load/validate the replacement, seek to the closest valid position, and resume only after explicit prior playback state is known.
- Language changes do not reset panorama camera or narration state. Switching to a different real audio locale later must follow the same load/seek rule rather than silently replacing audio.
- Lifecycle, route change, interruption, and disposal must release sessions and textures deterministically.

## Acceptance

The implemented locale controller, RTL/LTR direction, stale-value fallback, preference persistence, and panorama-state continuity have automated coverage. Real process restart, alternate voices, speed control, multilingual captions/audio, and human screen-reader/linguistic QA remain **NOT EXECUTED / NOT IMPLEMENTED**.
