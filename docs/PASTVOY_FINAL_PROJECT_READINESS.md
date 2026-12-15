# PastVoy — Final Project Readiness

Date: 26 November 2026, 21:50 (Asia/Jerusalem) · Repository `C:\src\tourguy` · App `apps/flutter_mobile`
Branch `codex/project-pause-academic-preservation` @ `b25714e` (no new commits). PastVoy contains **no** practice
exercises (QuizPop, Grade App, Shopping Cart, Named Routes are separate projects under `practice/`).

## 1. Sources used for the requirements
| Source | What it says | Location |
|---|---|---|
| Course syllabus (Lecture 1, Dr. Adnan Agbaria) | Weeks 7–10 "AI Integration": REST/JSON *connecting Flutter to AI*; prompt engineering (system prompts, few-shot, **structured output**); multimodal (vision, camera, **speech**); testing, security & responsible AI (hallucinations, **API keys**, prompt injection). Weeks 12–13: project presentations — **"Demo, architecture, AI component, defense"**. Final project = 50 % of grade | `OneDrive\Desktop\פיתוח אפליקציות מובייל חכמות עם AI\Lec1_AIbD.pdf` |
| Student project proposal (TourGuy) | Screens: Home, site selection, site details, 360 "time travel", **smart AI guide (ask questions, AI answers)**, **Settings (language, captions, voice explanations)**; AI-based voice guide; answers based on prepared site information | same folder, `הצעה פרויקט.docx` |
| Course PRD v2 (Hady Amasha & Amjad Falah) | FR-01…FR-15, screen inventory incl. Settings | `docs/academic_submission/pastvoy_prd/PastVoy_PRD_Final_Hady_Amjad_v2.docx` |
| Official final-project rubric | **Not available locally** — every "rubric" statement below is an inference from the syllabus and must be confirmed with the lecturer | — |

## 2. Final app features — verified on Android 26 Nov 2026 (emulator TourGuy_API_35, debug, VS Code "PastVoy — Android")
| Feature | Status | Evidence |
|---|---|---|
| Guest Home (no sign-in), hero, search, featured destination | PASS | pastvoy_01_home.png |
| Discover: search, category + country filters, 4 demo destinations | PASS (filter → 1 result) | pastvoy_09_discover_filter_offline.png |
| Site Details with demo/uncertainty disclosure | PASS | pastvoy_02_site_details.png |
| Take Me Back → content-pack validation → synthetic 360 panorama | PASS | pastvoy_03_take_me_back_timeline.png |
| 360 viewer: drag, zoom (1.00×→1.50×), reset, static fallback | PASS | pastvoy_05_360_viewer_zoom_1.5x.png |
| Historical timeline: two **fictional** periods, switch keeps view | PASS | pastvoy_04_timeline_dusk_period.png |
| Narration with synchronized captions, play/pause/seek, transcript | PASS (played to 0:15) | pastvoy_07, pastvoy_08 |
| Provenance panel (6 assets SHA-256 verified) | PASS | pastvoy_08 |
| Offline (airplane mode): transcript, navigation, Discover | PASS | pastvoy_08, pastvoy_09 |
| Ask PastVoy (offline deterministic retrieval, labelled "OFFLINE DEMO · NOT LIVE AI") | PASS as offline demo | pastvoy_06_ask_pastvoy_offline_answer.png |
| Language selector; Arabic RTL; back to English | PASS | pastvoy_10_arabic_rtl_home.png |
| Background/resume | PASS (state kept) | — |
| `flutter analyze` / `flutter test` | clean / **57/57** (run twice, 26 Nov) | `tmp/verify/logs/PASTVOY_SUMMARY.txt` |
Screenshots: `docs/runtime_evidence_20261126_android/` (adb captures, PROVENANCE.md).

## 3. PRD / proposal coverage
| Requirement | Status | Note |
|---|---|---|
| FR-01 guest start, FR-02 list/search/filter, FR-03 site details | Implemented + Android-verified | |
| FR-04/05 Take Me Back + 360 interactions | Implemented + verified | Panorama is a **synthetic engineering fixture**, not a reconstruction of a real site |
| FR-06 period switch keeps view | Implemented + verified (synthetic) | |
| FR-07 narration/captions/transcript | Implemented + verified | Narration only for period A; English only; bundled audio, **not AI-generated voice** |
| FR-08/15 provenance, rights, uncertainty | Implemented for synthetic pack | No authentic, rights-cleared historical content |
| FR-09 Ask PastVoy safe answers/abstention | Implemented **offline only** | see §4 |
| FR-10/11 failure recovery, offline | Implemented + verified | |
| FR-12 language + RTL | Partial | he/ar/fr: 132/132 keys; **de/es/it/pt: 128 of 132 missing** (English fallback); no human review |
| Settings screen (proposal + PRD screen inventory: language, captions, voice, reduced motion) | **Not implemented** | Only a language bottom sheet exists; PRD v2 already notes "no Settings screen" |
| Proposal "drone video past vs present" | Replaced by 360 panorama (PRD scope) | Explain in presentation |
| Real historical narrative for Caesarea etc. | **Not implemented** (deliberately synthetic, labelled) | Weakens the "historical tourism" demo |

## 4. AI component verification
- **What exists:** deterministic keyword retrieval over predefined synthetic answers, offline, with sources, uncertainty and refusal; one AI-generated *image* fixture (labelled). Per `docs/COURSE_AI_REQUIREMENTS.md`, **no AI model runs in the app, no AI API is called, no generative output exists.**
- **What the course appears to require:** an "AI component" demonstrated and defended (weeks 12–13), taught through REST connection of Flutter to AI services, system prompts, structured output, speech/vision, and responsible-AI handling of API keys and hallucinations.
- **Assessment:** the offline demo **cannot be claimed to satisfy** the AI component. Evidence from the syllabus and the student's own proposal indicates a real AI integration is expected. This is the **largest final-project risk**.
- **Suggested in-scope route (needs owner approval before any code):** keep the offline path as the fallback; add a real Ask PastVoy mode that calls an LLM through a small server-side proxy (no API key inside the APK), with a system prompt restricted to the site's prepared information, structured JSON output (answer, sources, uncertainty), refusal when out of scope, rate limits, and tests for prompt injection/hallucination. Optional (week 9): text-to-speech for answers. Confirm provider/budget and the rubric with the lecturer first.

## 5. Android runtime stability
- Launches and runs all main flows on API 35 emulator; no Flutter exception seen in sampled debug console.
- Warnings: `android:enableOnBackInvokedCallback` not set; emulator slow-frame stats; untranslated-message notices.
- Each `flutter run`/`pub get` regenerates `app_localizations_ar.dart` with raw bidi controls; run `dart run tool/normalize_arabic_l10n_bidi.dart` + `dart format` (VS Code task "Course: 3b") before committing. Current file: content identical to HEAD, CRLF line endings only.
- Not tested: physical Android phone, TalkBack, release build, iOS (needs macOS/Xcode).
- Builds need ≥ 15 GiB free on C:; free space today 7.3–9.8 GiB (page file grows by ~5 GB during build + emulator).

## 6. Presentation / submission readiness
| Item | Status |
|---|---|
| Working demo on emulator | READY (debug) |
| Runtime screenshots with provenance | READY (10) |
| PRD v2 (15 sections) | Exists; needs Settings/AI rows corrected to match the app |
| Architecture explanation | Existing docs (`docs/ARCHITECTURE.md`, M-reports) |
| AI component for defense | **NOT READY** (offline demo only) |
| Source control | Work on branch; `docs/academic_submission/`, `practice/`, new evidence folders **untracked** — commit after review |

## 7. Remaining blockers (ordered)
1. Confirm the final-project AI requirement with the lecturer; approve and implement a real, secured AI integration (or obtain written acceptance of the offline retrieval demo).
2. Decide whether a Settings screen (language, captions, voice) is required — proposal promised it.
3. Disk space ≥ 15 GiB for further Android builds (C:\r87 cleanup waits for OneDrive sync of its backup).
4. Correct PRD v2 rows (Settings, AI) and commit the academic material after review.
5. Optional: real (rights-cleared) content for at least one site to strengthen the historical-tourism story.

## Update 2026-11-26 23:45 — Login and Settings implemented (not committed)

- Single-user Login (HadyAmasha) before Home, with server-side verification in `services/api` (PBKDF2 hash outside the repo, rate limiting, bearer sessions, logout revocation). See `docs/PASTVOY_AUTHENTICATION.md` for the security model; local runs use HTTP on loopback and are labelled as not encrypted.
- Settings screen: language, captions, narration autoplay, transcript by default, reduce motion, appearance (system/light/dark), account + Log out. Preferences persist with shared_preferences.
- Ask PastVoy: inline validation for empty / too-long questions before any request.
- Verification: `flutter analyze` no issues; `flutter test` 97/97 (57 existing + 40 new); API tests 18/18; emulator end-to-end against the real server with a throwaway test password: wrong password rejected, authorized login → Home, Settings → Dark mode, Log out → Login (screens in `tmp/verify/screens/e2e_*.png`).
- Still open: the owner's real password hash must be created (`PastVoy: set sign-in password` task); no HTTPS deployment; sessions are memory-only (no secure-storage plugin); live AI component still not implemented.
