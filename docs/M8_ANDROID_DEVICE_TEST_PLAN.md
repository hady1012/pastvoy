# M8 Physical Android Test Plan

Status: **BLOCKED — phone acknowledged but unavailable; no connection requested and no ADB scan performed**

When an authorized phone becomes available:

Use an M9 trace-enabled profile candidate built with `TOURGUY_PERF_TRACE=true`; record the exact commit and preserve structured `TOURGUY_PERF` logs. Never enable tracing in a release distribution build.

1. Record model, Android/API, ABI, RAM, free storage, display refresh rate, battery/thermal state, and build SHA. Use one profile or release candidate consistently.
2. Install cleanly, perform five cold starts, and preserve `am start -W`, crash, and ANR logs.
3. Run the offline Petra synthetic journey in airplane mode. Verify both periods, fallback, narration, captions, transcript, and restart recovery.
4. Capture settled PSS/RSS before switching, after 30 switches, after 60 switches, and after a 60-second idle. Record decoded-image disposal and OOM/crash evidence.
5. Perform 20 rapid alternating selections; confirm latest-request-wins, camera/zoom retention, no stale announcement, and responsive fallback.
6. Record Flutter DevTools/profile timeline or Perfetto frame evidence during rotation, zoom, and switching. Do not substitute emulator `gfxinfo`.
7. Play narration, switch periods, background/foreground, lock/unlock, interrupt audio, and test speaker plus available wired/Bluetooth routes.
8. Run human TalkBack traversal, 200% text, RTL, touch-target, contrast, and static-fallback checks.
9. Run a 15-minute sustained panorama/audio session and record memory, jank, battery delta, temperature/thermal throttling, and crashes.
10. Store screenshots, logs, traces, and a signed PASS/FAIL/BLOCKED matrix under a device-specific evidence directory.

No physical-device result may be inferred from M8 emulator evidence.
