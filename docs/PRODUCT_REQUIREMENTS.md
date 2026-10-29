# Product Requirements

## Product promise

Help a visitor understand how a real place looked, changed, and mattered while clearly separating documented evidence, inference, and artistic interpretation.

## P0 pilot

The pilot supports one rights-cleared site and one reviewed historical period. A visitor can:

1. Launch without an account.
2. Select the site manually without granting location access.
3. Review the era and evidence-confidence summary.
4. Tap **Take Me Back**.
5. Explore a 360-degree scene through touch, with optional gyro.
6. Play or pause narration and read synchronized captions or a transcript.
7. Reset orientation, disable motion, and use a static fallback.
8. Inspect sources, confidence labels, license, and credits.
9. Download a pack and replay it offline after integrity validation.

Location-assisted suggestions are P0 only after the manual journey and offline pack are reliable. The app must show candidates and require confirmation; it must not claim exact landmark identification from GPS.

## P1

- Source-grounded text questions with citations and abstention.
- English, Hebrew, and Arabic content after human historical and linguistic review.
- Optional speech input and provider-backed TTS with explicit cost and privacy controls.
- Curated offline FAQ when live AI is unavailable.

## P2

- Up to three validated landmarks.
- Multiple eras, optional navigable 3D or AR, and institutional tooling when pilot evidence justifies them.

## Non-goals for the first slice

- Accounts, payments, location permission, open-ended AI, AR, navigable 3D, or multiple sites.
- Automated historical reconstruction.
- Any claim that a synthetic fixture represents a real site.

## Accessibility requirements

- Every non-canvas control has a screen-reader name, role, state, and usable touch target.
- Captions/transcript are always available with narration.
- Touch-only navigation and a static fallback are mandatory.
- Respect reduced motion, larger text, contrast, and RTL layout.
- Never encode evidence confidence by color alone.

## Definition of done

A feature is done only when implementation, proportionate automated tests, manual steps, accessibility and privacy review, documented edge cases, and verification evidence are present.

