# PastVoy Course MVP Demo Script

Target length: 3–5 minutes. Use the Android 15/API 35 emulator and the installed profile APK. Keep the emulator at phone size and begin on Home.

## Before class

1. Start the legacy-named `TourGuy_API_35` emulator and confirm the PastVoy launcher opens.
2. Open the app once, verify audio output, and return to Home.
3. Keep `evidence/flutter-m10/audit/` available as the visual fallback.
4. Do not describe the synthetic scenes as Petra, an archaeological reconstruction, or verified history.

## Spoken walkthrough

### 0:00–0:30 — Purpose and scope

“PastVoy is an offline-first historical-tourism prototype. A guest can discover a destination, enter an immersive panorama, change the displayed period without losing their viewing direction, and use synchronized narration, captions, a transcript, and a source-linked offline guide. This Course MVP uses synthetic engineering fixtures; it does not claim to reconstruct Petra or any real historical period.”

Show the Home hero, the no-sign-in message, and the offline-access button.

### 0:30–1:10 — Discover a destination

1. Tap **Where do you want to explore?**
2. Search for **Petra**.
3. Point out the explicit **DEMO CONTENT** and **ILLUSTRATED PLACEHOLDER** labels.
4. Open Petra.

“The destination profile is local and searchable. The disclosure states that the profile has no claim-level source review or licensed real-site imagery in this build.”

### 1:10–1:40 — Enter Take Me Back

Tap **Take Me Back**.

“The app validates the bundled content manifest, byte lengths, SHA-256 hashes, provenance, and offline rights before showing the fixture. This scene is explicitly labeled synthetic and does not depict Petra.”

### 1:40–2:35 — Interactive panorama and timeline

1. Drag the panorama to a distinctive direction.
2. Use **Zoom in**, then **Reset view**.
3. Select **Fictional Dusk Grid**.
4. Show that the new panorama appears at the retained camera direction and zoom.

“The switch is asynchronous and cancellation-safe. The previous decoded panorama remains until the replacement is ready. Camera yaw, pitch, and field of view are preserved. The second asset is labeled as an AI-generated abstract engineering fixture—not archaeology or historical evidence.”

Show **Static fallback**, then return to **Interactive view**. Point out the missing-narration disclosure for the second fictional period.

### 2:35–3:30 — Narration, captions, and transcript

Switch back to **Fictional Early Grid**.

1. Tap **Play narration**.
2. Let the time and caption advance.
3. Pause and resume once.
4. Open **Full transcript**.

“Narration, WebVTT captions, and the transcript are bundled and work without a network connection. Captions follow the real audio position rather than a UI timer. The transcript remains available independently of playback.”

### 3:30–4:15 — Accessibility and trust

“Controls expose semantic labels and minimum touch targets. Automated tests cover RTL reflow, 2× text, timeline selection, caption and transcript behavior, static fallback, failed-load retention, and rapid-switch cancellation. Human TalkBack and VoiceOver testing are still required.”

Show **Validated provenance** and **Available offline**.

### 4:15–4:45 — Ask PastVoy and release boundary

1. Open **Ask PastVoy**.
2. Select **Which details are historically verified?**
3. Point out **OFFLINE DEMO · NOT LIVE AI**, the uncertainty notice, and manifest sources.

“Ask PastVoy uses deterministic bundled answers; it is not a live or on-device model. There is no cloud backend or API key in this MVP. Unsupported questions are not guessed, and the displayed engineering-manifest references are not historical evidence. The actual course requirement for a live AI feature was not found in the authorized repository, so that grading requirement is UNVERIFIED.”

Close with: “This is GO for an emulator course demonstration, but not for public distribution. Physical Android, native iOS, human accessibility, authentic historical review, and commercial rights remain open gates.”

## Emulator fallback

If the emulator cannot be used live:

1. Show `evidence/flutter-m10/audit/10-home-after.png` through `23-transcript-after.png` in order.
2. Use `evidence/flutter-m10/offline/offline-panorama.png` for the network-disabled proof.
3. Show `evidence/flutter-m10/apk/APK_METADATA.txt` for the installed artifact identity and hash.
4. State clearly that screenshots are recorded evidence, not a live interaction.
