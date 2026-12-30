#!/bin/bash
cd "$(dirname "$0")/.."
mkdir -p shots
( i=100; while true; do adb exec-out screencap -p > shots/$i.png 2>/dev/null; echo "SHOT $i $(date +%T)" >> shots/times.txt; i=$((i+1)); sleep 4; done ) &
LOOP=$!
timeout 1800 flutter test integration_test/all_features_test.dart -d emulator-5554 --reporter expanded
CODE=$?
kill $LOOP
adb logcat -d | grep -iE "FATAL EXCEPTION|AndroidRuntime: |clipboard" | head -20
exit $CODE
