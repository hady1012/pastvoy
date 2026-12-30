#!/bin/bash
cd "$(dirname "$0")/.."
mkdir -p shots
adb shell settings put global hide_error_dialogs 1
adb shell cmd package compile -m speed -f com.google.android.tts >/dev/null 2>&1
echo "Letting the emulator settle"; sleep 90
( while true; do
    echo "FOCUS $(date -u +%T) $(adb shell dumpsys window 2>/dev/null | grep -m1 mCurrentFocus | tr -d '\r')"
    sleep 15
  done ) > shots/focus.txt &
LOOP=$!
timeout 900 flutter test integration_test/all_features_test.dart -d emulator-5554 --reporter expanded
CODE=$?
kill $LOOP
echo "== window in front =="; awk '{$2="";print}' shots/focus.txt | uniq -c | head -30
echo "== crashes =="; adb logcat -d | grep -E "FATAL EXCEPTION|ANR in|Denying clipboard|E AndroidRuntime" | head -20
exit $CODE
