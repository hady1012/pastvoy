# Progress Log

## 2026-11-12 — M14 complete English UI localization

### Implemented

- Created `codex/m14-english-ui-localization` from clean baseline `1bf9f36e5bdaae4681275fb3510a9369ee8739ce`.
- Expanded the English ARB from 4 to 132 stable UI messages and regenerated all eight locale classes.
- Extracted active Home, Discover, Details, Take Me Back, panorama, timeline, narration, transcript, Ask PastVoy, safe error, disclosure, accessibility, announcement, plural, and placeholder text.
- Kept destination records, historical timeline/content-pack prose, reviewed-content metadata, Ask PastVoy educational content, captions/transcript, and narration outside UI ARBs.
- Preserved the seven non-English ARBs without machine translation. Their original four draft strings remain; 128 new messages explicitly fall back to English.
- Added tests for ARB key/placeholder integrity, English fallback, plurals/dynamic values, and absence of hardcoded English phrases in presentation-layer Dart.

### Boundaries

- No content hash, panorama behavior, camera state, audio asset/timing, application identifier, account, payment, monetization, live AI, cloud, or Expo change was made.
- Professional translation, linguistic/historical/legal review, locale-aware content/date/search behavior, physical-device testing, TalkBack, and VoiceOver remain open.

## 2026-11-12 — M13 localization foundation and production-readiness architecture

### Implemented

- Preserved baseline `4a707cc82e48dbffe491ba9588a32be7944a6ca7`, the `codex/m12-physical-android` branch, and all uncommitted M12 documentation; no commit, remote, Expo, device, or store action occurred.
- Added Flutter `gen_l10n`, ARBs for English, Hebrew, Arabic, French, Spanish, German, Italian, and Portuguese, automatic device fallback, persistent explicit locale selection, RTL direction, accessible selectors on Home/Take Me Back, and visible incomplete-translation disclosure.
- Added automated coverage for supported/stale stored locales and locale switching during panorama use. The test verifies camera orientation and the existing narration controller/widget state survive the switch.
- Documented product acceptance, Android/iOS release gaps, OWASP-aligned threat/privacy boundaries, global scaling, startup/pilot assumptions, multilingual content workflow, voice fallbacks, freemium UX, store billing, server-authoritative AI allowance accounting, and subscription unit economics.

### Honest limitations and decision

- Only selector/coverage strings are draft-localized; most UI, errors, dates, search, historical content, captions, transcript, and the one synthetic English narration remain English. No translation has qualified human review.
- No alternative voice, playback-speed UI, multilingual audio, account, paid entitlement, billing SDK/product, purchase, live AI, API key, backend, production signing, or deployment was added.
- Physical Android M12 remains BLOCKED; native iOS, store sandboxes, TalkBack/VoiceOver, linguistic QA, authentic historical rights/review, and production release remain NOT EXECUTED/BLOCKED.
- **GO for local foundation review; NO-GO for translated-product, premium-voice, freemium-service, production-AI, store, or production claims.**

## 2026-11-12 — M12 physical Android qualification blocked at device gate

### Environment and detection

- Preserved PastVoy rebrand baseline `4a707cc82e48dbffe491ba9588a32be7944a6ca7` and created `codex/m12-physical-android` without changing history.
- Verified Flutter 3.47.9, Dart 3.13.7, Android SDK/platform/build-tools 36, Java 21, accepted Android licenses, ADB 37.0.1, and 19.33 GB free on the system drive.
- Performed one authorized `adb devices -l` inventory. It found only `emulator-5554`; zero physical Android phones were connected.
- Stopped all device operations at the gate. No emulator substitution, install, launch, property query, connectivity change, personal-data access, or physical-device claim occurred.

### Verification and decision

- Repository gates remain healthy: formatting PASS with 34 files and zero changes, analyzer PASS, and 46/46 tests PASS.
- Physical navigation, panorama gestures/performance, offline recovery, audio routes, background/foreground behavior, crash/ANR capture, battery/thermals, and phone accessibility remain **BLOCKED**.
- Human TalkBack and subjective audio checks remain **NOT EXECUTED**.
- **M12 Android NO-GO / BLOCKED** until one authorized, unlocked phone appears in ADB `device` state after USB-debugging authorization.
- Prepared a fresh release-mode APK for owner-operated wireless sideloading without installing it. Verified package `com.tourguy.flutter_mobile`, PastVoy label, version `1.0.0` (1), SDK 24–36, three ABIs, v2 debug signature, 56,704,926-byte size, and SHA-256 `0BF5EC974CA43D8A73EEE2D81CB9AA1D8EAE8330AA59F81C25DFBD9E48DBEDC2`.
- Documented an approval-gated private GitHub Release procedure. No Git remote is configured and no repository, push, tag, release, APK upload, or publication occurred. Manual wireless installation does not provide ADB performance traces, automated logs, or full M12 qualification.

## 2026-11-12 — PastVoy controlled visual rebrand

### Implemented

- Preserved the verified M11 offline-guide foundation in local commit `cc7cf2f0578d83531e76cef2603bcc5011b9912d`, then created `codex/pastvoy-rebrand` without rewriting history.
- Updated active Flutter product copy, Home wordmark/tagline, Material application title, Ask PastVoy labels, accessibility naming, Android display label, and iOS display/name fields.
- Preserved Android/iOS package identifiers, namespaces, Kotlin path, Flutter directory/package, content identifiers, trace schemas, stable internal Dart/test symbols, Expo source, and historical milestone records.
- Documented `pastvoy.com` as an intended but unverified/inactive website, policy, support-information, future API, and future verified-deep-link domain. No purchase, ownership claim, DNS, hosting, email, account, or deep-link action occurred.
- Added a technical-identifier migration assessment and rebrand verification record. The existing Material 3 forest/parchment/amber design remains dependency-free, readable, responsive, and RTL-oriented.

### Verification

- Formatting and analysis pass; 46/46 tests pass; the diff check and identifier audit pass.
- A profile APK built, installed, and launched on the existing Android 15/API 35 emulator. The APK label is PastVoy while package `com.tourguy.flutter_mobile` remains unchanged.
- Emulator observation verified PastVoy Home, Discover/Petra navigation, panorama, Ask PastVoy, the `NOT LIVE AI` disclosure, and a deterministic answer. App-process logs contain no fatal exception match.
- One emulator `System UI isn't responding` dialog appeared after cold boot/install; **Wait** recovered it and the full app journey passed. This is recorded as emulator infrastructure instability, not app success evidence by itself.
- Physical Android, native iOS, human TalkBack/VoiceOver, domain control, production signing/store release, authentic historical review/rights, and live AI remain blocked or not executed.
- Rebrand changes passed final local baseline review; no push, merge, deployment, or publication occurred.

## 2026-11-10 — Flutter M11 AI Historical Guide foundation

### Implemented and verified

- Preserved M10 at `67b7387e06cb5aefda7b7bab19f9f05bf59b7cbb` and created `codex/m11-ai-guide-foundation` with a clean starting tree.
- Integrated Ask TourGuy inside Take Me Back with question input, suggestions, explicit offline/not-live-AI disclosure, loading, empty, error, answer, sources, uncertainty, and safe unsupported-question states.
- Added provider-neutral presentation, knowledge, retrieval, adapter, validation, and attribution contracts. The active repository is deterministic and local; the future AI adapter is not called from Flutter.
- Added four synthetic educational entries whose sources are bundled engineering manifests, not historical evidence. No authentic claim, invented citation, API key, provider SDK, network call, personal-data flow, or new dependency was introduced.
- Added focused tests for retrieval, input validation, suggestions, sources, uncertainty, loading/error/unsupported states, semantics, RTL, and 2× text scaling, plus the existing end-to-end journey assertion for the embedded entry point.
- Built and installed the profile app on Android 15/API 35. Observed Home → Discover → Petra → Take Me Back, panorama rendering, period switching, guide loading, and a source-linked answer. A second answer succeeded with emulator Wi-Fi and mobile data disabled; networking was restored. Captured logs contain no fatal runtime match.

### Deferred and decision

- The official course AI rubric is unavailable, so AI-specific compliance remains **UNVERIFIED**.
- Live inference, authentic historical guidance, physical Android, native iOS, TalkBack, VoiceOver, production privacy/security, and public distribution remain **NOT EXECUTED / BLOCKED**.
- **M11 GO for an internal offline Android-emulator academic demonstration; NO-GO for live AI or production.**

## 2026-11-10 — Flutter M10 Course MVP Release Candidate

### Preserved baseline and UI/accessibility correction

- Audited and committed M9 at `d6e4309f1d853c52304b7a2a6e55c90e96d6042a`, then created `codex/m10-course-mvp-release-candidate` for the focused local M10 baseline; no push, merge, publication, or deployment occurred.
- Updated Android/iOS display names to TourGuy, corrected obsolete M2/offline copy, exposed a search label, expanded the country selector, wrapped category filters, made destination cards large-text responsive, and removed duplicate image/badge semantics.
- Automated 2× text plus RTL testing found and verified the country-selector overflow correction. The complete integrated course-flow test now reuses an explicitly injected validated pack so it remains deterministic under the full parallel suite.
- Camera gesture deltas now repaint within `PanoramaViewer` and commit the surrounding experience once at interaction end. Camera yaw/pitch/FOV, zoom/reset, period switching, failure retention, and static fallback remain covered.

### Verification and artifact

- Final gates passed: 30 Dart files formatted with zero changes, analyzer clean, 38/38 tests passed, and `git diff --check` clean.
- The Android 15/API 35 emulator completed Home → Discover → Petra → Details → Take Me Back, panorama drag, 1.50× zoom, reset to 1.00×, static fallback, period switching, missing narration, audible narration/captions, transcript, and a network-disabled cold launch. Network settings were restored. No matching fatal/ANR/Flutter error was recorded for the final APK run.
- A final uninstrumented profile APK built and installed successfully: package `com.tourguy.flutter_mobile`, version `1.0.0` (1), 94,245,037 bytes, SHA-256 `0190ecb1d9c7d672898abddba70bc69747d38fdf3a4f0239f6b14741e0b4b3dd`.
- Comparable gesture traces showed the intended build-phase reduction (2.757 ms to 2.220 ms in the first matched 360-frame run), but raster variability made total frame time worse; no FPS, total-frame, or physical-device improvement is claimed.
- Repository search found no official course rubric requiring live AI. AI grading compliance remains **UNVERIFIED**; no live AI, provider, key, backend, or cloud service was added.
- **M10 GO for an internal Android-emulator course demonstration; NO-GO for public production.** Physical Android, native iOS, human TalkBack/VoiceOver, authentic historical review/rights, and production readiness remain open.

## 2026-11-10 — Flutter M9 performance instrumentation and Pompeii governance

### Preserved baseline and implementation

- Audited and preserved M8 documentation at local commit `9509c451d037a78b349b2aea47f42440fc300f0a`, then created `codex/m9-performance-pilot-governance` from that commit.
- Added opt-in, release-disabled tracing with process-monotonic timestamps, process-scoped correlations, Timeline tasks/instants, structured profile logs, and bounded 60-frame aggregates.
- Instrumented Flutter startup, content-pack/per-asset integrity validation, panorama bundle load, actual decode, controller publication, first painted usable frame, old-image disposal, audio initialization, and audio cleanup.
- Added focused tests for correlation/duration behavior and single first-frame emission after a correlated panorama paint. Existing accessibility, captions, transcript, RTL, large-text, and M2–M8 regressions remain included.

### Profile evidence

- Built an 89.9 MB trace-enabled profile APK and ran it on the known Android 15/API 35 TourGuy emulator without physical-device discovery.
- Five valid Flutter startup spans measured a 106.163 ms median from Dart `main` to first application frame.
- Twenty warm switches measured a 127.727 ms median from transition request to first usable panorama frame and a 13.225 ms median from decode completion to that frame.
- PSS was 136,380 KB before switching, 148,598 KB after 10, 150,302 KB after 20, and 149,398 KB after later idle. This emulator run approached a plateau; physical leak freedom remains unqualified.
- Flutter frame batches recorded 714/840 frames over 16.667 ms. This is an actual profile-emulator jank signal, not a physical-device or FPS qualification, and no optimization was made without physical traces.

### Historical governance

- Added a preliminary Pompeii claim matrix separating documented facts, interpretations, disputed comitium chronology, source gaps, visual implications, expert requirements, and rights status.
- Added a rights register that independently blocks LiDAR, photos, plans, textures, models, renders, narration, commercial use, and offline redistribution. CC BY-NC-SA is not treated as commercial permission.
- No historical visual was generated, no asset was incorporated, and no rights holder or expert was contacted.

## 2026-11-09 — Flutter M8 quality and historical-pilot preparation

### Preserved baseline

- Audited and reran the M7 gates, then preserved the 19-file timeline implementation in local commit `32f7175a43ca665df53d35f2096206a617155f21`.
- Created `codex/m8-quality-historical-pilot` from that exact commit. Expo and dependency manifests remain unchanged; no push, merge, or deployment occurred.

### Profile-emulator qualification

- Built and installed one current profile APK on the TourGuy Android 15/API 35 emulator. Five successful cold starts measured 3,250–5,762 ms (median 3,730 ms); an earlier run timed out during emulator System UI instability and is retained as a failure rather than discarded.
- After 30 timeline switches, settled PSS rose from 135,149 KB to 143,742 KB. After 60 switches it was 144,427 KB, only 685 KB above the first settled batch; a later reading fell to 139,572 KB. This run did not show continuing linear growth, but it does not prove the absence of a leak on physical devices.
- Twenty additional rapid taps left the latest period responsive without a matching app crash/OOM log. Offline switching, background/foreground state restoration, visual camera continuity, and ExoPlayer release when narration became unavailable passed.
- Android `gfxinfo` exposed zero Flutter-rendered frames for this SurfaceView and SurfaceFlinger latency output was unusable, so sustained frame pacing and jank are **NOT MEASURED**. No optimization was made without a measurable code defect.

### Product preparation

- Selected the Pompeii Forum as a conditional research candidate for late Samnite/Hellenistic and Augustan/early-imperial periods. Official and scholarly sources support feasibility, and an Open Heritage 3D LiDAR dataset exists.
- The survey is CC BY-NC-SA and Park imagery/reproduction generally requires authorization and may require fees. The candidate is **not rights-cleared for commercial production**. No reconstruction or AI-generated historical visual was created.
- Physical Android remains **BLOCKED** without requesting a connection. Human TalkBack/VoiceOver and native iOS remain **NOT EXECUTED**.

## 2026-11-09 — Flutter M7 interactive Historical Timeline prototype

### Baseline and implementation

- Preserved M6 at local commit `35261fef443cfa86740aca235797e47610161cb3` and created `codex/m7-interactive-historical-timeline`.
- Integrated the M6 controller into the existing Take Me Back panorama rather than creating a disconnected screen.
- Added an accessible two-period selector with exact `120 BCE` and explicitly fictional uncertain `Circa 40 BCE–20 CE` values, visible selected/loading states, announcements, retry, RTL wrapping, and large-text coverage.
- Refactored the panorama into a controlled camera surface. Drag, pinch/buttons, reset, and static fallback remain; yaw/pitch/FOV survive period replacement.
- Added a second visibly distinct AI-generated abstract panorama. Both local assets are synthetic, offline-redistributable engineering fixtures with byte-length and SHA-256 verification; neither represents a place or archaeological reconstruction.
- Existing narration/captions remain on the first period. Switching disposes/pauses old playback; the second period displays an explicit narration-unavailable state.

### Verification

- Android 15/API 35 emulator launch and the full Home → Discover → Petra → Take Me Back → select period journey passed in debug mode. Period replacement, retained camera view, static fallback, disclosures, and narration-unavailable behavior were observed and captured under `evidence/flutter-m7/`.
- Automated failure injection proves the previous working panorama remains after a failed next load. Automated rapid switching proves stale results cannot replace the latest request. These failure paths were not induced in the packaged emulator build.
- Final quality-gate totals are recorded in `M7_VERIFICATION_REPORT.md`. Physical devices, TalkBack human navigation, and native iOS remain unqualified.

## 2026-11-09 — Flutter M6 timeline and iOS engineering foundation

### Preserved baseline

- Committed the audited M5 source, tests, and documentation at `b8cedd0aa1df49de9b8e5fcab280959f13822a59`, then created `codex/m6-timeline-ai-foundation`.
- Preserved Expo and the M2–M5 Flutter journey. Physical-device discovery was not repeated; the M5 Android hardware gate remains **BLOCKED**.

### Engineering preparation

- Added Flutter's standard iOS scaffold to the existing app while retaining Android platform metadata. Windows cannot build/sign/run it, so iOS is **NOT EXECUTED** pending the documented Mac/Xcode procedure.
- Added immutable pure-Dart timeline models supporting BCE/CE, exact and uncertain ranges, named eras, localized multinational sites, multiple reconstructions, provenance, review/confidence, narration, captions, rights, and offline packs.
- Added a UI-independent selection controller that preserves yaw/pitch/FOV, rejects invalid/unavailable periods, ignores stale rapid-switch results, retains current content on failure, and releases stale/replaced panorama handles.
- Added UX, iOS, and future AI-guide architecture. No historical UI/content, AI SDK/provider, API key, cloud resource, or dependency was introduced.

### Verification

- Final M6 gates passed: formatting clean across 25 Dart files, analyzer clean, 28/28 automated tests, and `git diff --check` clean. The 16 existing M2–M5 tests remain green. Native iOS and physical-device behavior remain outside Windows verification.
- The reviewed M6 source, tests, generated iOS scaffold, and documentation were preserved in a focused local baseline commit before M7 began.

## 2026-11-09 — Flutter M5 qualification resumed

### Preserved baseline and device gate

- Preserved verified M4 in local commit `e4842ffe6170e4845d656fb46e5bb12207dc1383` and created `codex/m5-physical-readiness` from that commit.
- The single authorized ADB inventory, performed before the interruption, listed only `emulator-5554`. Physical Android testing is **BLOCKED**; USB, driver, wireless, and repeated physical-device discovery were not performed.
- Verified M5 source, tests, and documentation were preserved together in a focused local baseline commit before M6 work began. Expo and RSTBIT remain untouched.

### Profile emulator measurements

- Reused one profile APK (76,631,987 bytes; SHA-256 `5D20A9C7CEF3A505E78D893FD0134D695C6783672AB0214E1B64249D2AD2AE68`) on the Android 15/API 35, 1080×1920, 60 Hz emulator.
- Three cold starts measured 2,531–2,871 ms (mean 2,690 ms). Home memory measured 109,076–116,829 KB PSS and 201,812–209,216 KB RSS. Each cold start logged one skipped-frame event reporting 61–70 frames.
- Flutter startup tracing reported 1,449.795 ms to first frame, 1,074.678 ms to framework initialization, and 3,341.584 ms to first rasterized frame.
- Three coarse CTA-to-panorama semantic-ready observations measured 2,720–3,382 ms (mean 3,036 ms), including UIAutomator capture overhead. Panorama memory measured 132,763–133,519 KB PSS and 229,640–230,456 KB RSS.
- A Flutter VM timeline retained the final 4.082 seconds of scripted panorama interaction. Across 170 paired frames, UI work averaged 2.29 ms (max 6.92 ms); raster work averaged 6.41 ms, p95 16.91 ms, max 46.22 ms. Ten raster frames exceeded 16.667 ms and one exceeded 33.333 ms. Shell-injected input gaps make frame-start intervals unsuitable as a sustained-FPS claim.
- No speculative renderer optimization was made: the marginal emulator raster signal requires physical profile evidence before accepting a remedy or target.

### Reliability and accessibility

- Airplane-mode profile verification passed: cold launch, panorama, narration to 0:03, captions, pause/resume control, and zero fatal-log matches; network settings were restored afterward.
- Three emulator background/foreground audio cycles passed and advanced to 0:06, 0:09, and 0:12 while preserving pause/resume intent.
- Android accessibility hierarchy showed all observed actionable targets at least 144×144 physical pixels (48×48 dp at density 3). Existing tests cover 1.5× text, RTL, captions, transcript, and static fallback.
- UIAutomator serialized `Full transcript` before `Forward 5 seconds`, which is a potential traversal-order risk but not proof of TalkBack order. Added explicit Flutter semantics sort keys in visual order and a focused regression test. UIAutomator serialization remained unchanged, so human TalkBack validation is still required.
- TalkBack human testing, physical audio interruptions/routes, headphones/Bluetooth, thermal behavior, and physical sustained performance are **NOT EXECUTED** or **BLOCKED**.
- Final M5 gates passed: formatting clean across 21 files, analyzer clean, 16/16 tests, incremental profile build/install successful, and `git diff --check` clean.

### iOS and future architecture

- The Flutter app currently has no `ios/` platform directory. Native iOS compilation/testing cannot run on Windows and is **NOT EXECUTED**; the M5 report records a future Mac/Xcode procedure.
- Added a future Historical Timeline product and architecture proposal covering multiple countries/sites, site-specific periods, aligned panoramas, preserved camera state, bounded decoding/cache policy, sources, review/confidence, rights, narration/captions, and offline packs. No timeline code, AI API, or dependency was added.

### Decision

- **M5 is NO-GO for physical-device or release qualification** while the required Android phone is absent and iOS is unscaffolded/untested. Emulator measurement, offline recovery, lifecycle, and automated accessibility work are complete within available scope.

## 2026-11-05 — Flutter M4 audible narration and emulator readiness

### Implemented and verified

- Preserved the verified M3 baseline in local commit `e5a8cfac40b5163fa60bdcfbeedc32abebdc2ece` and created `codex/m4-audible-narration`; the verified M4 source, tests, and documentation were subsequently preserved together in a focused local baseline commit before M5 began.
- Added bundled offline audio playback through `just_audio` 0.10.6 and speech-session handling through `audio_session` 0.2.4.
- Added play, pause, resume, slider/±5-second seek, completion, replay, loading/error feedback, lifecycle pause/conditional resume, and noisy-route pause.
- Captions are selected from the real audio position rather than a UI timer; the transcript remains available independently.
- Formatting was clean, Flutter analysis reported no issues, and 15/15 tests passed. Six focused narration tests use a fake playback controller and cover state, seeking/cues, completion, failure, lifecycle, large text, and RTL.
- Android 15/API 35 emulator verification exercised the real platform audio player. Position advanced, pause held state, resume preserved position, seeking selected the final cue, completion exposed replay, Android reported speech audio focus and a 22,050 Hz mono AudioTrack, and the transcript opened.
- Captured debug-emulator cold-start, memory, frame, audio, lifecycle, screenshot, UI-hierarchy, and crash-scan evidence under ignored `evidence/flutter-m4/`.

### Measured limitations

- Debug cold start was 8,205 ms. Panorama-state memory was 302,750 KB PSS / 399,916 KB RSS. A 13-frame Android View sample reported 9 janky frames; this sample is too small and debug/emulator-biased, so it is diagnostic rather than a release target.
- Coarse panorama semantic-ready detection was 4,311 ms and includes UIAutomator hierarchy-capture overhead.
- No matching fatal Android/Flutter crash entry was found in the captured runtime scan.
- A profile-mode APK built and installed successfully. Its emulator cold start was 2,793 ms; home memory was 119,995 KB PSS / 212,596 KB RSS; panorama memory was 141,750 KB PSS / 239,252 KB RSS; and the coarse semantic-ready observation was 3,072 ms. The available two-frame post-reset sample is not enough to claim sustained FPS or jank.
- Profile cold start still logged 69 skipped frames on this emulator. Physical-device profiling is required before optimization targets are accepted.
- Aligned the Android app with the audio/JNI plugins' already installed NDK 28.2.13676358 requirement after the first build emitted a mismatch warning.

### Blocked and decision

- `adb devices -l` exposed only the emulator. Physical Android audio, performance, thermal, interruption, route-change, and accessibility verification is **BLOCKED**, not passed.
- No iOS build or runtime verification was attempted; iOS remains **NOT TESTED**.
- **GO** for the scoped M4 offline narration implementation and Android-emulator demonstration. **NO-GO** for physical-device or production release qualification.

## 2026-11-05 — Flutter M3 synthetic interactive panorama

### Implemented

- Preserved the verified M2 baseline at commit `bfd99c65b3d5c6d48410f0645445c8d5e2e78461` and developed M3 on `codex/m3-interactive-panorama`.
- Added a dependency-light interactive equirectangular viewer with touch rotation, pinch and button zoom, reset, loading, and static fallback.
- Reused the repository's existing synthetic engineering fixture byte-for-byte. The UI explicitly states that it depicts neither the selected destination nor any real place or historical period.
- Added a WebVTT caption timeline, full transcript, narration-asset foundation, provenance disclosure, safe-path checks, required-asset checks, offline-license checks, byte-length verification, and SHA-256 validation for five bundled assets.

### Verified on Android emulator

- Android 15/API 35, 1080×1920: Home → Discover → Petra → Take Me Back → interactive panorama completed without startup crash, Flutter exception, or visible overflow.
- Drag changed the rendered view; injected two-finger input changed zoom from 1.00× to 1.37×; the zoom button advanced it to 1.62×; reset returned to 1.00×; static fallback disabled motion controls and retained the fixture.
- The timed caption advanced to the second WebVTT cue, the full transcript opened, and the provenance panel reported five validated assets and no historical claim.
- Coarse semantic-ready panorama observation: 3.029 seconds, including UI-hierarchy polling overhead. Stabilized cold app launch: 6.874 seconds (`am start -W`) on this debug emulator.
- Panorama-state memory snapshot: 253,992 KB total PSS, 338,548 KB total RSS, and 8,460 KB swap PSS. Android `gfxinfo` reported zero frames for the Flutter SurfaceView, so FPS/jank are **NOT MEASURED**.

### Automated verification

- `dart format`: 18 files, zero changes.
- `flutter analyze`: no issues.
- `flutter test`: 9/9 passed, including manifest integrity, unsafe-path rejection, M2 regression coverage, fallback, captions, and transcript behavior.

### Boundaries and decision

- Audible narration playback, gyro, physical-device performance, authentic reconstruction, reviewed historical narrative, and licensed site imagery remain unverified or unimplemented.
- **M3 GO for the scoped synthetic offline engineering milestone on the Android emulator.** Physical-device release qualification remains NO-GO.

## 2026-11-04 — Flutter M2 offline browsing MVP

### Implemented and verified

- Preserved the Expo M1 implementation and introduced the intended Flutter mobile direction under `apps/flutter_mobile`.
- Implemented the complete Home → Discover → Site Details → Take Me Back preview journey using Material 3 and feature-oriented presentation, domain, and local-data layers.
- Added four local demonstration profiles, search, category/country filters, illustrated placeholder thumbnails, responsive layouts, accessible controls, and an empty-search recovery state.
- Clearly labels all profiles as demonstration content and the Take Me Back screen as a non-interactive preview. No licensed imagery or historically reviewed narrative is claimed.
- Initial browsing is genuinely offline: it performs no network request and requires no account, backend, GPS, AI service, or paid provider.
- `dart format .` completed, `flutter analyze` reported no issues, and 6/6 focused widget tests passed.

### Deferred

- Interactive panorama, narration, captions, gyro, content-pack verification, licensed historical content, location, maps, and AI guidance.
- Android 15/API 35 emulator evidence is recorded separately under ignored `evidence/flutter-m2` storage; physical-device M1 gates remain unchanged.

### Decision

- **M2 GO for the scoped offline Flutter browsing MVP.** The app built, installed, and launched on the existing Android 15/API 35 emulator. The Home → Discover → Petra search → Site Details → Take Me Back preview journey was exercised successfully and captured. Interactive 360° functionality and historically reviewed content remain explicitly outside M2.

## 2026-10-28 — Phase 0 and M1 repository foundation

### Implemented and verified

- Repository state and toolchain inspected.
- Project baseline and master prompt read completely.
- Phase 0 documentation, architecture decisions, risks, contracts, fixture-backed API, and mobile synthetic slice added.
- `pnpm verify`: TypeScript compilation passed; 7 Vitest tests passed across contracts and mobile logic.
- `python -m pytest services/api/tests`: 6 API and asset-integrity tests passed.
- `expo-doctor`: 21/21 checks passed.
- Expo production export: Android and iOS Hermes bundles completed and included the local panorama and narration assets.

### Implemented but not verified

- Physical-device panorama performance, memory, thermal behavior, lifecycle stability, airplane-mode playback, and assistive-technology operation.
- Native Android/iOS compilation and signing; only Metro/Expo production bundle export was available on this Windows host.

### Planned

- Content-rights/site selection matrix with real partner evidence.
- Licensed historical pack, download manager, generated API client, persistence, optional location, and field testing.

### Blocked

- Authentic historical experience: no approved pilot site, licensed reconstruction assets, or named expert reviewer.
- M1 device gate: requires representative physical iPhone and Android hardware.

### M1 stop boundary

- Founder conditions were audited: the prototype contains no AI, payments, accounts, GPS matching, AR, Unity, production backend, or authentic historical claim.
- Package compatibility check passed and the procedural panorama was visually confirmed neutral.
- No Android device tooling or iOS device tooling is available on this Windows host; therefore no physical-device benchmark is claimed.
- Work stops at M1. See `docs/M1_COMPLETION_REPORT.md` for the handoff and exact recommendation.

## 2026-10-28 — M1 hardware-gate preparation

### Verified

- Repository implementation, pinned dependencies, tests, Phase 0 documents, and M1 report exist.
- Added Expo development client; `expo install --check` reports dependencies up to date.
- Added direct 4K/8K first-frame and FPS sampling inside the panorama render loop.
- Android SDK 35/36, build-tools 35/36, command-line tools, ADB, and Java 21 are present.
- Environment/readiness, build/install, and evidence-collection scripts reject emulator serials and default all unexecuted manual rows to `NOT EXECUTED`.
- Expo Android prebuild completed.

### Failed or blocked

- Gradle debug APK build did not complete because the Kotlin Gradle plugin dependency fetch stalled; the bounded attempt was stopped. No APK or install result exists.
- ADB reports no connected physical Android device. No device protocol or measurements were executed.
- iOS local tooling is unavailable on Windows; no EAS cloud build was authorized or started.

### Decision

- **M1 remains OPEN / NO-GO. M2 remains unauthorized.**

## 2026-10-29 — M1 hardware-gate execution

### Verified

- Re-audited the repository, implementation, pinned dependencies, M1 documents, generated Android project, and Git state. The repository remains on `master` with no commits and all project files untracked.
- Environment: Windows 11 build 26300; Node 22.19.0; pnpm 11.25.0; Python 3.13.7; Temurin Java/Javac 21.0.9; Android SDK at the default user path; ADB 1.0.41 / platform-tools 37.0.1.
- `pnpm verify`: TypeScript passed; 7/7 Vitest tests passed.
- `.\.venv\Scripts\python.exe -m pytest services/api/tests`: 6/6 passed with one Starlette/AnyIO deprecation warning. The unqualified system Python command failed because pytest is intentionally installed only in `.venv`.
- `pnpm dlx expo-doctor apps/mobile`: 21/21 passed. `expo install --check`: dependencies up to date.
- Android and iOS Expo exports passed (758/760 modules respectively); each produced a 3.8 MB Hermes bundle containing the synthetic 4K/8K panoramas and WAV narration.
- All four PowerShell scripts passed parser validation.

### Failed or not executed

- Three native Android build invocations did not produce an APK. After resolving SDK environment and dependency-download issues, the reproducible blocker was Expo Modules Core native compilation under the long OneDrive/pnpm path: CMake reported 234-235-character object directories and Ninja failed with `build.ninja still dirty after 100 tries`.
- An arm64-only `SUBST` retry did not shorten canonical dependency paths and additionally exposed mixed-drive Kotlin incremental-cache warnings. The mapping was removed.
- ADB reported no attached device. Installation, startup, FPS, memory, thermal, 4K/8K device rendering, gyro, lifecycle, offline playback, audio/captions, accessibility, and fallback tests are all **NOT EXECUTED**.
- Gitleaks is configured in CI but was not executed locally: the executable is absent and the installed Docker CLI has no running engine. With no repository commit, no CI run exists.

### Decision and founder action

- **M1 remains OPEN / NO-GO. M2 remains unauthorized.**
- Build from a short, non-synced working copy such as `C:\src\tourguy`, run `pnpm install --frozen-lockfile` in that location, connect an authorized physical Android phone, and follow `docs/M1_HARDWARE_GATE.md`. iOS remains available through an existing Mac/iPhone Personal Team path, or an explicitly approved EAS physical-device build.

## 2026-10-29 — Android build recovery in short workspace

### Implemented and verified

- The existing arm64 hoisted-layout attempt was confirmed complete and failed; it was not still running or interrupted. Its log ends with the Expo Modules Core `build.ninja still dirty after 100 tries` error and no APK.
- Verified `nodeLinker: hoisted`, then removed stale dependency-layout influence by preserving the generated dependency trees under ignored evidence storage and performing a clean `pnpm install --frozen-lockfile`.
- Verified Expo autolinking resolves native modules directly from `C:\src\tourguy\node_modules`, with no `.pnpm` native `sourceDir`.
- Arm64-only, non-parallel development build passed in 6m54s and produced `app-debug.apk` (102,002,433 bytes; SHA-256 `9fb4bb8feaa32ce75f38a2c629af69309d5c757ea7779e36a1949dcc29fef72f`).
- Arm64-only release-evidence build passed in 11m33s and produced `app-release.apk` (50,338,665 bytes; SHA-256 `9654d02a3e870aaabe0a7a98ca4ea9a468c0fc07118f79b34d4394be3bb6ae66`).
- Both artifacts identify as `com.tourguy.app` version `0.1.0` / code 1, minimum SDK 29, target SDK 36, and contain only the `arm64-v8a` ABI.
- The release APK passed APK Signature Scheme v2 verification with the generated debug certificate and contains the embedded JavaScript bundle plus the synthetic 4K/8K panorama and WAV narration assets.

### Implemented but not verified

- The release-evidence artifact is self-contained at package inspection level. Offline launch/playback, audio, captions, 4K/8K rendering, gyro, lifecycle recovery, accessibility, FPS, memory, startup, and thermal behavior remain unverified on hardware.
- The Android APKs were not installed or launched because ADB reported no connected device.

### Planned

- Execute the existing Android physical-device protocol using the release-evidence APK, then execute the equivalent iPhone protocol through an existing Mac/Personal Team or a separately approved EAS device build.
- `TourGuy Discover — Worldwide Offline-First Travel Discovery` is recorded in the roadmap as a future product proposal only. It is not part of M1 or authorized implementation work.

### Blocked and decision

- Physical Android verification is blocked on an authorized arm64 Android phone. Physical iOS verification is blocked on access to a supported iPhone build/install path.
- Authentic historical content remains blocked on site approval, rights, source material, and qualified expert review.
- **M1 remains OPEN / NO-GO. M2 remains unauthorized.**

## 2026-10-29 — PowerShell environment recovery and safe installer

### Implemented and verified

- Root cause of normal-PowerShell `pnpm` failure: Node 22.19.0 and Corepack 0.34.0 were on the persisted machine PATH, and `C:\Users\user\AppData\Roaming\npm` was already on user PATH, but no pnpm shim existed there. Codex had supplied pnpm only through its private process PATH.
- The project declares `pnpm@11.25.0`; `C:\Program Files\nodejs\corepack.cmd pnpm --version` resolved exactly 11.25.0. Corepack created user-scoped pnpm/pnpx shims in the existing npm-bin directory. No PATH entry or application dependency changed.
- A fresh `powershell.exe -NoProfile` process reconstructed from persisted machine plus user PATH resolved pnpm 11.25.0 and ran `pnpm android:check` successfully.
- Added `scripts/android-install-release-evidence.ps1`, which does not require pnpm and safely verifies the pinned APK hash, SDK/ADB, physical-device identity, authorization, API/ABI compatibility, installation, package presence, launch process, immediate crash/ANR log scan, and evidence capture.
- The script passed PowerShell parsing and an actual no-device safety run. It reverified the 50,338,665-byte release APK and expected SHA-256, then refused installation and wrote an evidence report because ADB listed no device.

### Implemented but not verified

- The install/launch/evidence branches are implemented but could not execute without a connected authorized physical phone.

### Planned

- Connect one compatible physical arm64 Android phone and rerun the installer, then complete the guided M1 protocol.

### Blocked and decision

- APK installation, launch observation, startup, panorama, offline, lifecycle, gyro, performance, thermal, and accessibility checks remain `NOT EXECUTED` because no physical device is connected.
- **M1 remains OPEN / NO-GO. M2 remains unauthorized.**

## 2026-10-29 — Live Android installation attempt

### Implemented and verified

- Workspace, Node 22.19.0, pnpm 11.25.0, Java 21.0.9, Android SDK, ADB 1.0.41/platform-tools 37.0.1, APK package metadata, size, and expected SHA-256 were reverified.
- ADB server health and host features were readable. The server process was running from the expected Android SDK.
- `pnpm android:check` and `adb devices -l` both completed and returned an empty device list.
- `adb mdns services` found no previously paired Wireless debugging service on the local network.
- Read-only Windows Plug-and-Play inspection found no present Android, ADB, MTP/WPD, unknown, or failing USB device. The connected USB list contained only host/root infrastructure and an existing unrelated composite device. No relevant Android OEM/WinUSB text match was found in the installed driver inventory.
- The safe installer reran, verified APK integrity, refused installation, exited nonzero, and saved `evidence/android-install/20261029-115818/installation-report.txt` plus ADB version/device output.

### Implemented but not verified

- APK installation, package confirmation, launch, screenshot/UI hierarchy capture, and launch crash scan remain implemented in the installer but were not reached.

### Planned

- After Windows enumerates one authorized arm64 Android 10+ phone, rerun the existing installer and continue with the documented automated and guided M1 protocol.

### Blocked and decision

- Physical-device detection is blocked before ADB authorization: Windows currently does not enumerate a phone over USB. Installation and every application/device test remain `NOT EXECUTED`.
- **M1 remains OPEN / NO-GO. M2 remains unauthorized.**

## 2026-10-29 — Automatic Android connection recovery

### Implemented and verified

- `adb server-status` confirmed platform-tools 37.0.1 with healthy USB and mDNS backends, an existing host key, and no attached/offline/unauthorized device.
- Present and historical Windows PnP inspection found no Android, ADB, or phone MTP hardware instance; present USB devices had no error state. Recent System PnP/USB events contained no phone arrival or driver failure.
- The standard Microsoft MTP class driver is active. No SDK Google USB driver directory and no recognizable Android OEM/WinUSB driver inventory entry were found. Because Windows exposes no phone hardware ID, installing or binding any driver would be speculative and was not attempted.
- An ADB server restart was intentionally not performed: the server is healthy, no device is offline, and Windows has not enumerated hardware for a restarted server to discover.
- ADB supports `pair`, `connect`, and mDNS discovery. The host ADB key exists, but there is no wireless known-host record, `adb mdns services` found no service, and `adb devices -l` remained empty. No IP address was scanned or guessed.
- The safe installer reverified the expected APK and stopped nonzero before installation. Evidence: `evidence/android-install/20261029-120908`.

### Implemented but not verified

- USB and wireless install/launch paths remain ready but unexecuted because neither exposes an authorized physical phone.

### Planned

- Reconnect with a data cable/direct port and enable the correct phone-side USB mode, or complete Android's Wireless debugging pairing flow and supply its displayed endpoint/code.

### Blocked and decision

- APK installation, application launch, automated M1 collection, and all manual device tests remain `NOT EXECUTED` pending physical phone interaction or explicit wireless pairing authorization.
- **M1 remains OPEN / NO-GO. M2 remains unauthorized.**

## 2026-10-29 — Professional M1 hardware-verification handoff

### Implemented and verified

- Reverified the existing internal Android candidate without rebuilding: `com.tourguy.app` 0.1.0/code 1, arm64-v8a, minimum API 29, 50,338,665 bytes, expected SHA-256, APK Signature Scheme v2 with the generated Android debug certificate.
- Reverified the successful Gradle release log, embedded candidate path, repository state and `nodeLinker: hoisted` workspace configuration. The repository remains on `master` with no commits or remote and all project files untracked.
- Added `docs/M1_HARDWARE_TEST_MATRIX.md` as the authoritative Android/iOS matrix. Every device test defines preconditions, exact steps, expected result, evidence and status; all rows start `NOT EXECUTED`.
- Minimally extended the existing safe installer so a successful authorized-device run saves and opens a dated manual checklist tied to the matrix. Hash/device/install/launch behavior is unchanged.
- Aligned README, hardware gate, test plan and completion report around the same internal candidate, single Android entry point, two controlled iOS routes and explicit M1 completion criteria.
- Post-handoff validation passed: TypeScript compilation, 7/7 Vitest tests, 6/6 Python tests (one third-party deprecation warning), Expo Doctor 21/21, Expo dependency alignment, and all five PowerShell parsers. Validation caught and corrected a checklist here-string parsing issue before handoff; no device or install action occurred.

### Implemented but not verified

- The installer's successful-device checklist creation/opening path is parser-verified but cannot execute until an authorized physical Android device is available.

### Planned

- Execute the matrix on the approved Android phone and physical iPhone, resolve critical defects, then record founder acceptance.

### Blocked and decision

- All Android/iOS device rows remain `NOT EXECUTED`. No native iOS build or physical-device run exists.
- **M1 remains OPEN / NO-GO. M2 remains unauthorized.**

## 2026-10-29 — Secure local Git baseline and traceability

### Implemented and verified

- Confirmed `C:\src\tourguy` as both working directory and Git root. Reviewed 62 staged files before commit.
- Hardened ignore rules for dependencies, native/generated output, evidence, caches, IDE state, local configuration, APK/AAB/IPA files, signing keys/certificates and environment files; added LF/binary Git attributes for reproducible storage.
- Pre-commit scans found no suspicious credential/signing filenames, private-key headers, common cloud/API token forms, credential-bearing URLs or embedded Git-author email. The only staged binaries were the approved synthetic 4K/8K PNG panoramas and WAV narration. Gitleaks was unavailable locally; its CI job remains configured but has not run because no remote/CI execution exists.
- Reverified TypeScript compilation, 7/7 Vitest tests, 6/6 Python tests with one third-party deprecation warning, Expo Doctor 21/21, all PowerShell parsers and the unchanged APK SHA-256.
- Created initial local source baseline commit `0f50e2345ae9d597224ddde755756910b4869bf7` with message `chore: establish TourGuy M1 verified source baseline`.
- No remote was created; no push, deployment or publication occurred.

### APK traceability limitation

- The internal APK was built at 2026-10-29 11:43:36 +02:00; the initial commit was created at 16:21:48 +02:00. The APK therefore predates the commit.
- No deliberate mobile runtime source/dependency/content-manifest change occurred during the later baseline work, but no independent pre-build source snapshot exists and the generated Android tree is ignored. The APK is identified by its own SHA-256 and must not be claimed as produced from commit `0f50e23`.
- Documentation and repository/release-management files changed after the APK build and are included in the baseline/follow-up documentation history.

### Decision

- The source baseline is local and traceable; hardware verification remains `NOT EXECUTED`.
- **M1 remains OPEN / NO-GO. M2 remains unauthorized.**

## 2026-10-29 — Reproducible Android M1 build from Git baseline

### Implemented and verified

- Verified a clean local repository at source commit `59f2358ab212eaa8ba1d370c3d8088006c99040b` (tree `2155853f61cb151d508f89efd1d5a4f5f7faeb64`) with no remote.
- Preserved the original 50,338,665-byte candidate and reverified its SHA-256 `9654d02a3e870aaabe0a7a98ca4ea9a468c0fc07118f79b34d4394be3bb6ae66` before rebuilding.
- Pre-build verification passed: TypeScript, 7/7 Vitest tests, 6/6 Python tests, Expo Doctor 21/21, Expo dependency alignment and all PowerShell parsers.
- Ran `scripts/android-build-development.ps1 -ReleaseEvidenceBuild -Arm64Only` without dependency, runtime, content or feature changes. The clean native regeneration and arm64 release build passed in 6m41s.
- Produced the current internal candidate at `apps/mobile/android/app/build/outputs/apk/release/app-release.apk`: 50,338,665 bytes; SHA-256 `1356f31d3d477a260081babb85c85423b0be10ad1c5ded9e29e5c1f0ab0500b8`; package `com.tourguy.app` 0.1.0/code 1; minimum API 29; target API 36; ABI `arm64-v8a`.
- APK Signature Scheme v2 and zip alignment passed. The signer is the generated Android debug certificate with SHA-256 `fac61745dc0903786fb9ede62a962b399f7348f0bb6f899b8332667591033b9c`; the artifact is internal-only and not production-signed.
- Content comparison found 1,332 identical entry names with zero uncompressed payload, compressed-length or timestamp differences. The whole-file hash difference from the previous candidate is confined to APK container/signing representation; byte identity is not claimed.
- Updated the safe installer to pin the new hash and record source commit `59f2358ab212eaa8ba1d370c3d8088006c99040b`. Preserved the old and new candidates, logs and metadata under ignored evidence storage.

### Not executed / blocked

- No physical Android or iOS device was used. Installation, launch, 360-degree rendering, 4K/8K performance, gyro, audio/captions, airplane mode, lifecycle, memory, thermal and accessibility tests remain `NOT EXECUTED`.
- **M1 remains OPEN / NO-GO. M2 remains unauthorized.**

