#!/bin/bash
# Устанавливаем APK, запускаем игру, жмём «Новая игра», делаем скриншоты.
mkdir -p shots
adb install -r android/app/build/outputs/apk/release/app-release.apk
adb shell am start -n com.blockudokus.app/.MainActivity
sleep 12
adb exec-out screencap -p > shots/1_home.png
W=$(adb shell wm size | grep -o '[0-9]*x[0-9]*' | tail -1); X=${W%x*}; Y=${W#*x}
# «Новая игра» — внизу экрана
adb shell input tap $((X/2)) $((Y*90/100)); sleep 3
adb exec-out screencap -p > shots/2_after_new.png
adb shell input keyevent 4; sleep 2
adb exec-out screencap -p > shots/3_back.png
adb shell input tap $((X/2)) $((Y*60/100)); sleep 2
adb exec-out screencap -p > shots/4_tap.png
adb logcat -d -s BLOCKUDOKUS:I AndroidRuntime:E chromium:E > shots/log.txt || true
