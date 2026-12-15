# PastVoy Course Completion Audit

Audit date: 25 November 2026

Repository: `C:\src\tourguy`

Flutter application: `C:\src\tourguy\apps\flutter_mobile`

Audit type: read-only production/source inspection plus documentation output

## Android runtime verification — 26 November 2026, 20:36–20:55 (Claude)

Launched from VS Code configuration **"PastVoy — Android"** on emulator `TourGuy_API_35`
(Flutter 3.47.9, Dart 3.13.7, Temurin JDK 21, debug). Same day: `flutter analyze` no issues;
`flutter test` **57/57 passed** (run twice; one earlier run stalled under memory pressure and was terminated).

| Flow | Result on Android | Screenshot |
|---|---|---|
| App launch → Home | PASS | pastvoy_01_home.png |
| Featured card → Site Details (demo disclosure) | PASS | pastvoy_02_site_details.png |
| Take Me Back → synthetic panorama + timeline | PASS | pastvoy_03_take_me_back_timeline.png |
| Timeline period switch (Early Grid → Dusk Grid) | PASS, panorama changes | pastvoy_04_timeline_dusk_period.png |
| 360 viewer zoom control (1.00× → 1.50×), reset/static-fallback controls present | PASS | pastvoy_05_360_viewer_zoom_1.5x.png |
| Ask PastVoy offline answer (suggested question) | PASS; labelled OFFLINE DEMO · NOT LIVE AI | pastvoy_06_ask_pastvoy_offline_answer.png |
| Narration play/pause with captions; plays to completion | PASS | pastvoy_07_narration_captions_playing.png |
| Airplane mode: transcript, back navigation, Discover + category filter | PASS | pastvoy_08/09 |
| Language sheet → Arabic RTL, back to English | PASS | pastvoy_10_arabic_rtl_home.png |
| Background/resume (home gesture, reopen) | PASS, state preserved | — |

Console (sampled): no Flutter framework exception seen; warnings only — `OnBackInvokedCallback` not
enabled in the manifest (predictive back), 128 untranslated strings each in de/es/it/pt, emulator
slow-frame statistics, SDK XML version notice. Not tested: physical device, TalkBack, iOS.
`flutter run`/`pub get` regenerate `app_localizations_ar.dart` with raw bidi controls; the repository's
`tool/normalize_arabic_l10n_bidi.dart` + `dart format` restores content identical to HEAD (only CRLF line
endings differ; fix with `git checkout -- apps/flutter_mobile/lib/l10n/app_localizations_ar.dart`).
Evidence: `docs/runtime_evidence_20261126_android/` (10 adb captures + PROVENANCE.md).

## Re-audit addendum — 25 November 2026, 22:20 (Claude)

The audit below (17:27) is preserved unchanged. Facts that changed or were newly checked:

| Item | Current observation |
|---|---|
| Free space on C: | **5.6 GiB at 22:00, falling to 4.5 GiB by 22:25** while this audit wrote only a few KB (was 0.85 GiB at 17:27), so free space is still unstable. Still below the 10–15 GiB recommended for Gradle/Android builds |
| Branch / HEAD | Unchanged: `codex/project-pause-academic-preservation` @ `b25714e`, tracking origin |
| `app_localizations_ar.dart` | **No uncommitted change.** `git diff HEAD` is empty for `lib/l10n/`; last change is commit `baf9938` (2026-11-12, "complete Arabic UI translation draft"). The earlier "changed file" report most likely referred to that commit or to a regeneration that produced identical output. Nothing was reverted |
| Untracked | `docs/PASTVOY_COURSE_COMPLETION_AUDIT.md`, `docs/academic_submission/` (PRD v1/v2 + evidence_v2), `practice/`, `tmp/` — none of these has Git history |
| App tests | 9 test files / 57 `test`/`testWidgets` cases in `apps/flutter_mobile/test`, matching the M15a 57/57 record; **not re-run** |
| iOS folder | `ios/Runner`, `Runner.xcodeproj`, `Runner.xcworkspace`, `RunnerTests` present; no Mac available, so iOS stays NOT VERIFIED |
| PRD evidence | `evidence_v2/PROVENANCE.md` documents eight adb captures from 2026-11-19 (emulator-5554) and keeps them separate from historical photographs |

No Flutter SDK was available in this audit environment, so no analyzer, test or
runtime result was produced. Run `tmp/verify/verify_course.ps1` on Windows to
replace the historical results with current ones. The Final decision below still
applies, except that the blocker is now "insufficient free space for Android
builds", not "critical".

## Executive assessment

PastVoy does not need a new project or an architectural rewrite. The existing
Flutter application already implements the academic Course MVP journey, the
offline synthetic 360-degree experience, fictional timeline, narration and
captions, deterministic offline Ask PastVoy demonstration, and localization
foundation. The project can be completed for the course using the existing
architecture.

The immediate blocker is the workstation, not the Flutter design. C: had only
910,704,640 bytes free (about 0.85 GiB) at the final audit measurement. No
Flutter, Gradle, emulator, dependency-resolution, or Android build command was
run. A system-managed page file grew to 13,091,155,968 bytes during the audit,
after an earlier safe cleanup had temporarily raised free space to about 6.38
GiB. At least 10 GiB, preferably 15 GiB, must be made stable before builds.

## 1. Current Git state

| Item | Observed state |
|---|---|
| Root | `C:/src/tourguy` |
| Branch | `codex/project-pause-academic-preservation` |
| HEAD | `b25714ef64ae8e23624b3b5a44b3f9456ef8f529` |
| HEAD date | 2026-11-16 18:02:48 +02:00 |
| HEAD subject | `docs: normalize project pause formatting` |
| Remote | `origin = https://github.com/hady1012/pastvoy.git` |
| Upstream | `origin/codex/project-pause-academic-preservation` |
| Remote default | preservation branch |
| Tags | none |

The preservation branch contains the milestone history through M15a. Git
ancestry checks confirmed that M10, M11, M12/M13, M14, M15a, and the PastVoy
rebrand tips are all ancestors of the current HEAD.

The tracked application tree has no working or staged source diff. The working
tree is not clean because academic PRD files, screenshot evidence, Practice
3–6 work, and temporary audit/render files are untracked. These files were not
discarded or added to Git during this audit.

No commit, push, merge, branch change, deployment, package-identifier change,
or production source edit was performed.

## 2. Latest completed milestone and active state

There are three different milestone meanings and they must not be conflated:

1. **Latest completed source milestone:** M15a multilingual UI engineering
   drafts at `899cbbabd13e8d603a3de48f9853f4cfdd9b783a`. English, Hebrew, Arabic,
   and French have complete 132-key UI catalogs. The French baseline has
   recorded formatting, analyzer, 57/57-test, and diff-check evidence. All
   translations remain draft and require human review.
2. **Latest fully emulator-verified Course MVP feature milestone:** M11 at
   `cc7cf2f0578d83531e76cef2603bcc5011b9912d`. It added the deterministic
   offline Ask PastVoy foundation and recorded 46/46 tests plus Android-emulator
   offline verification.
3. **Latest attempted qualification milestone:** M12 physical Android. It is
   **BLOCKED**, because the authorized inventory found only an emulator and no
   physical phone.

Commercial development is paused by `docs/PROJECT_PAUSE.md`. The current active
work is academic preservation, recovery, re-verification, and course
submission—not commercial product expansion.

## 3. Existing functionality

### Implemented and historically verified

- Guest/no-login Home screen.
- Home → Discover → Site Details → Take Me Back navigation.
- Four local demonstration destinations, search, category and country filters,
  empty-result recovery, and responsive cards.
- Integrity-validated offline content pack with safe-path, byte-length, SHA-256,
  rights, license, attribution, confidence, and provenance metadata.
- Synthetic interactive panorama with drag, pinch/button zoom, reset, loading,
  error retention, and static fallback.
- Two-period fictional timeline with BCE/CE handling, uncertainty disclosure,
  rapid-switch cancellation, and preservation of yaw, pitch, and field of view.
- Bundled English engineering narration, audio focus, play/pause/resume/seek,
  lifecycle handling, synchronized WebVTT captions, and transcript.
- Deterministic offline Ask PastVoy answers with input validation, allowlisted
  local sources, uncertainty, abstention, error/retry, and context reset.
- Explicit `OFFLINE DEMO / NOT LIVE AI`, synthetic-content, AI-generated-fixture,
  placeholder, and no-historical-claim disclosures.
- Material 3 theme, SafeArea use, responsive layouts, RTL, semantics, large-text
  reflow, and opt-in performance tracing.
- Persistent locale selector using `shared_preferences`.

Historical evidence includes M10's 38/38 tests and full emulator flow, M11's
46/46 tests and offline guide flow, and M15a's recorded 57/57 tests. These are
preserved milestone results; they were **not rerun** in this audit.

### Implemented but currently unverified

- Current preservation-branch compilation after deletion of generated
  `build`, `.dart_tool`, and project-local `.gradle` outputs.
- All eight locale registrations on the current Windows checkout.
- Current Android launch after the latest localization commits.
- Current iOS plugin resolution and compilation.

### Partially implemented

- Localization: English, Hebrew, Arabic, and French have complete engineering
  draft catalogs; Spanish, German, Italian, and Portuguese still contain
  substantial English fallback. No native-speaker approval exists.
- Settings: language selection is implemented as an accessible bottom sheet,
  but there is no standalone Settings screen.
- Historical guidance: Ask PastVoy is an offline deterministic retrieval demo,
  not live or generative AI.
- Content: source/provenance enforcement exists for the synthetic pack, but no
  authentic expert-approved and rights-cleared reconstruction exists.

### Not implemented

- Authentic historical reconstruction and approved claim-level content.
- Production backend, accounts, cloud delivery, analytics, crash reporting,
  payments, subscriptions, production AI, GPS flow, or server entitlements.
- Production Android/iOS signing and store submission.
- Complete multilingual historical content, captions, transcript, and audio.
- Human TalkBack/VoiceOver qualification.
- Production domain, policies, support channel, deep links, and monitoring.

### Outside the Course MVP unless an official rubric says otherwise

- Commercial marketplace/platform architecture.
- Payments and subscriptions.
- Live provider-backed AI.
- Multi-site cloud content operations.
- Production analytics/marketing infrastructure.
- Authentic commercial reconstruction and rights acquisition.

## 4. Test and artifact evidence

The current source contains 57 statically declared Dart/Flutter tests across
nine test files. Coverage includes content-pack validation, timeline models and
transitions, narration, captions, localization parity, RTL/large text, complete
widget journeys, offline guide behavior, and performance trace correlation.

### Current audit commands

| Command | Status | Exit code / evidence |
|---|---|---|
| `flutter doctor -v` | BLOCKED / NOT RUN | Disk below safety gate; no exit code |
| `flutter pub get` | BLOCKED / NOT RUN | Disk below safety gate; no exit code |
| `dart format --output=none --set-exit-if-changed lib test` | BLOCKED / NOT RUN | Phase 3 deferred as a unit; no exit code |
| `flutter analyze` | BLOCKED / NOT RUN | Dependencies/generated metadata absent; no exit code |
| `flutter test` | BLOCKED / NOT RUN | Dependencies/generated metadata absent; no exit code |
| `flutter devices` | BLOCKED / NOT RUN | Emulator/build work paused; no exit code |

### Preserved release artifacts

- M10 profile APK: `evidence/flutter-m10/apk/TourGuy-course-mvp-profile.apk`,
  94,245,037 bytes, SHA-256
  `0190ECB1D9C7D672898ABDDBA70BC69747D38FDF3A4F0239F6B14741E0B4B3DD`.
- M10 traced profile APK: 94,245,037 bytes, separately hashed as
  `D10406EB7E3F92D18BDCCE9CD8F6E5F902D92F32B7567BF4DE39D29217E920F3`.
- Two preserved legacy Expo APKs of 50,338,665 bytes each exist under
  `evidence/android-build-reproducibility`; they are not the current Flutter
  Course MVP and must not be submitted as such.
- No AAB, IPA, or Xcode archive was found in the inspected application/evidence
  locations.

All APKs are internal evidence. None is production-signed or a public-release
artifact.

## 5. Android readiness

### Static status

- Namespace/application ID: `com.tourguy.flutter_mobile`.
- Display label: `PastVoy`.
- Version: `1.0.0+1`.
- Java/Kotlin target: 17.
- NDK: `28.2.13676358`.
- Release configuration still uses the debug signing key and is therefore not
  production ready.
- The manifest requests no camera, location, microphone, network, tracking, or
  storage permission for the current offline Course MVP.

### Emulator status

The existing `TourGuy_API_35` AVD configuration is present: Android API 35,
Google APIs, x86_64, Pixel 6 profile, 1080×2400 at density 420. Its data/snapshot
files were not changed or wiped.

M10/M11 historically verified launch, Home, Discover, Site Details, Take Me
Back, panorama gestures, period switching, narration/captions/transcript,
network-disabled operation, Ask PastVoy, and fatal-log checks. Current runtime
verification and new screenshots are **BLOCKED** by disk space.

Back navigation is implemented with ordinary Flutter routes and explicit
`Navigator.pop` where required, and is covered by prior widget/runtime evidence;
it still needs one fresh emulator pass after recovery.

### VS Code F5 workflow after disk recovery

1. Ensure C: has at least 10–15 GiB stable free space.
2. Open `C:\src\tourguy` in VS Code and open
   `apps/flutter_mobile/lib/main.dart`.
3. If the Flutter extension does not identify the nested project, open
   `C:\src\tourguy\apps\flutter_mobile` in a second VS Code window. Do not
   create a new project.
4. Run `flutter pub get` in the Flutter application directory.
5. Start the existing `TourGuy_API_35` AVD from the VS Code device picker or
   Android Device Manager; do not wipe or recreate it.
6. Select `TourGuy_API_35` in the VS Code status bar.
7. Use **Run and Debug → Dart & Flutter**, then press **F5**.
8. Verify the complete journey and capture screenshots/logs before making any
   code change.

## 6. iOS readiness

### What can be confirmed statically on Windows

- Standard Flutter iOS project/workspace and Runner test target are present.
- Deployment target: iOS 15.0.
- Device families: iPhone and iPad.
- Placeholder bundle ID: `com.tourguy.flutterMobile`; tests use the matching
  `.RunnerTests` identifier.
- Swift version: 5.0.
- Signing style: Automatic, with no committed Apple development team.
- Display name: PastVoy.
- Portrait and landscape orientations are declared.
- `audio_session`, `just_audio`, and `shared_preferences_foundation` are present
  in the locked dependency graph; actual CocoaPods/SPM integration is not
  verified on Windows.
- No current feature requires camera, microphone, location, contacts, tracking,
  or background-audio permission. No speculative permission should be added.
- Flutter source uses SafeArea, responsive constraints/wrapping, semantics,
  RTL, and large-text tests. This is useful static evidence, not proof of iPhone
  layout or accessibility behavior.

### Not verifiable on Windows

- Xcode build and link.
- CocoaPods/SPM plugin resolution.
- Apple signing/provisioning.
- iPhone Simulator or physical iPhone runtime.
- Audio routes, interruptions, silent mode, lock screen, memory pressure,
  thermal behavior, VoiceOver, Dynamic Type extremes, Reduce Motion, Switch
  Control, archive validation, or TestFlight.

### Required Mac/Xcode checklist

1. Use an authorized Mac with a repository-compatible Flutter stable version,
   supported Xcode, command-line tools, and CocoaPods if required.
2. Run `flutter doctor -v`, `flutter pub get`, and the full Flutter quality
   gates before opening Xcode.
3. Resolve plugins and open `ios/Runner.xcworkspace`, not only the `.xcodeproj`.
4. Assign the authorized Apple team and replace app/test placeholder bundle IDs
   together; do not reuse another app's identifier without a migration decision.
5. Build on an iOS 15+ Simulator, then one authorized physical iPhone.
6. Verify every Course MVP screen, safe areas in portrait/landscape, panorama
   gestures, fallback, timeline state, narration, captions, transcript,
   lifecycle, interruptions, offline launch, and locale persistence.
7. Test VoiceOver order/labels, Dynamic Type accessibility sizes, contrast,
   Reduce Motion, Switch Control, touch targets, and RTL.
8. Capture Xcode logs, device/OS details, screenshots, crash logs, and memory/
   performance evidence. Do not mark iOS PASS until this evidence exists.

## 7. PRD and course-MVP compliance

The revised academic PRD retains all 15 required sections, User Flow,
wireframes, ERD, testable functional requirements, and eight real emulator
screenshots. The implementation classification below prioritizes the Course MVP
and does not promote future commercial requirements into current blockers.

| Requirement area | Classification | Evidence / limitation |
|---|---|---|
| FR-01 guest opening | IMPLEMENTED AND VERIFIED | M10/M11 emulator and widget evidence |
| FR-02 Discover/search/filter | IMPLEMENTED AND VERIFIED | Local repository, UI tests, emulator journey |
| FR-03 Site Details | IMPLEMENTED AND VERIFIED | Navigation and disclosure tests/evidence |
| FR-04 Take Me Back after validation | IMPLEMENTED AND VERIFIED | Validated bundled pack and journey tests |
| FR-05 drag/zoom/reset/fallback | IMPLEMENTED AND VERIFIED | M10 emulator plus focused tests |
| FR-06 period switching/camera preservation | IMPLEMENTED AND VERIFIED | Controller/UI tests and emulator evidence |
| FR-07 narration/captions/transcript | IMPLEMENTED AND VERIFIED | Narration tests and M10 runtime evidence |
| FR-08 source/license/credit disclosure | IMPLEMENTED AND VERIFIED for synthetic fixture | Authentic content remains unavailable |
| FR-09 Ask PastVoy safe answers/abstention | IMPLEMENTED AND VERIFIED as offline demo | Not live AI |
| FR-10 validation failure/recovery | IMPLEMENTED AND VERIFIED | Hash/path/failure-injection tests |
| FR-11 offline route | IMPLEMENTED AND VERIFIED | Network-disabled emulator evidence |
| FR-12 language/RTL | PARTIALLY IMPLEMENTED | Four complete drafts, four fallback catalogs, no human approval |
| FR-13 optional future location | OUT OF COURSE SCOPE | No permission or GPS flow added |
| FR-14 future live AI | OUT OF COURSE SCOPE / UNVERIFIED | Depends on missing official AI rubric |
| FR-15 block unsupported/unlicensed content | PARTIALLY IMPLEMENTED | Enforcement exists; authentic rights/content remain blocked |

The project remains honest about synthetic material. Modern archaeological
photographs in the PRD are references with attribution/licenses and are not
represented as historical reconstructions.

## 8. Disk-space blocker

An earlier authorized safe cleanup removed 4,217,202,512 bytes (3.928 GiB) of
regenerable project output and inactive temporary data. Free space temporarily
reached approximately 6.38 GiB. During this audit, Windows expanded/used its
system-managed page file and free space fell to about 0.85 GiB.

Major remaining storage locations:

| Location | Approximate size | Status / risk |
|---|---:|---|
| `C:\Users\user\.android\avd` | 18.27 GiB | Protected emulator data; do not delete/wipe |
| `C:\Users\user\.gradle` | 12.94 GiB | Global cache; separate approval required |
| `C:\Users\user\AppData\Local\Android\Sdk` | 11.71 GiB | Required SDK; do not delete |
| system `pagefile.sys` | 12.19 GiB at final check | Windows-managed; do not delete manually |
| Ubuntu WSL `ext4.vhdx` | 37.93 GiB logical size | Requires controlled WSL export/move/compact plan |
| `hiberfil.sys` | 6.28 GiB | System feature; changing hibernation requires owner approval |
| `C:\Users\user\AppData\Local\pnpm` | 5.09 GiB | Global store used by other projects |
| `C:\src\flutter\bin\cache` | 2.45 GiB | Global Flutter cache; separate approval required |
| repository `node_modules` | 1.27 GiB | Existing dependencies; do not remove casually |
| evidence dependency backup | 1.09 GiB | Historical evidence; protected |

Only C: is currently exposed as a filesystem drive. Practical alternatives are:

- Add/mount a secondary or external development drive, then move Gradle cache,
  Pub cache, selected SDK/cache data, and AVD storage through supported
  environment/configuration mechanisms.
- Export/import the WSL distribution to the new drive and verify it before
  removing the original distribution storage.
- With separate approval, selectively prune obsolete Gradle versions/caches;
  `~/.gradle/caches` alone is about 10.58 GiB. This forces downloads and can
  affect every Gradle project, so it was not done here.
- With separate approval and a recovery plan, review hibernation/page-file
  settings through Windows system controls. Never delete their files directly.

## 9. Blockers and risks

- Critical and unstable C: free space.
- Official AI grading rubric not available in the repository.
- No current physical Android device qualification.
- No macOS/Xcode/iPhone qualification.
- No human accessibility qualification.
- No expert-approved, rights-cleared historical content.
- Translation drafts lack native-speaker and historical/legal review.
- Android release signing remains debug-only; iOS identity/signing is a
  placeholder.
- `apps/flutter_mobile/README.md` is outdated: it describes the M4 boundary and
  says AI guidance is not implemented, although M11 and later source are now on
  the branch. Correct it only in a separately authorized documentation task.

## 10. Prioritized remaining tasks

Each mission should be small, independently testable, and performed on a new
academic `codex/` branch only when code changes are authorized.

1. **Storage stabilization mission** — obtain approval for one supported storage
   action and maintain 15 GiB free through a reboot/idle period. Acceptance:
   stable free-space measurements and no loss of SDK, AVD, source, evidence, or
   unrelated-project data.
2. **Current-baseline quality mission** — from `apps/flutter_mobile`, run
   `flutter doctor -v`, `flutter pub get`, localization generation/normalization,
   format check, analyzer, all tests, and diff check. Acceptance: actual exit
   codes and logs; no source changes unless a defect is separately authorized.
3. **Android emulator requalification mission** — reuse `TourGuy_API_35`, install
   the current app, execute every Course MVP path including offline and back
   navigation, collect logs, and capture current screenshots. Acceptance: no
   fatal runtime errors and a complete evidence index.
4. **Course rubric closure mission** — obtain the lecturer's official project
   and AI requirements, map every item to current evidence, and decide whether
   offline deterministic Ask PastVoy satisfies the academic requirement.
5. **Localization scope mission** — decide which languages the course submission
   actually requires. Human-review only those required languages; do not expand
   to commercial localization without authorization.
6. **Documentation reconciliation mission** — update the stale Flutter README,
   release checklist, and completion report with current evidence while
   preserving historical reports.
7. **Mac/iOS qualification mission** — execute the Mac checklist and record
   Simulator plus physical-iPhone evidence. This cannot be completed on Windows.
8. **Final academic submission mission** — verify the PRD, screenshots, demo
   script, source branch, and Moodle-required artifacts; no store release or
   commercial claims.

## Final decision

**Architecture: SUFFICIENT for the academic Course MVP.** No new Flutter project,
backend, live AI service, account system, or rewrite is required to complete the
course submission.

**Current execution readiness: BLOCKED by disk space.** The preserved source and
historical evidence support a strong Course MVP, but fresh Android verification
and all iOS runtime claims must wait for stable storage and, for iOS, a Mac with
Xcode and an authorized Apple development setup.
