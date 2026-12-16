#!/bin/bash
# Устанавливаем APK, запускаем игру, жмём «Новая игра», делаем скриншоты.
mkdir -p shots
adb install -r android/app/build/outputs/apk/release/app-release.apk
adb shell am start -n com.blockudokus.app/.MainActivity
sleep 12
adb exec-out screencap -p > shots/1_home.png
W=$(adb shell wm size | grep -o '[0-9]*x[0-9]*' | tail -1); X=${W%x*}; Y=${W#*x}
# «Новая игра» — внизу экрана
adb shell input tap $((X/2)) $((Y*78/100)); sleep 3
adb exec-out screencap -p > shots/2_after_new.png
adb shell input keyevent 4; sleep 2
adb exec-out screencap -p > shots/3_back.png
adb shell input tap $((X/2)) $((Y*60/100)); sleep 2
adb exec-out screencap -p > shots/4_tap.png
adb logcat -d -s BLOCKUDOKUS:I AndroidRuntime:E chromium:E > shots/log.txt || true
# перетаскиваем первую фигуру на поле и снимаем результат
adb shell input swipe $((X/6)) $((Y*80/100)) $((X/2)) $((Y*45/100)) 900; sleep 2
adb exec-out screencap -p > shots/5_drag.png
adb shell input swipe $((X/2)) $((Y*80/100)) $((X/3)) $((Y*30/100)) 900; sleep 2
adb exec-out screencap -p > shots/6_drag2.png
adb logcat -d -s BLOCKUDOKUS:I AndroidRuntime:E > shots/log2.txt || true
