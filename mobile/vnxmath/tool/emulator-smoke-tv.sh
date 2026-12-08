#!/usr/bin/env bash
# Прогон vnxMATH на эмуляторе Android TV только пультом: «ОК», стрелки и
# цифры, без касаний экрана. Проверяет, что игра есть в лаунчере телевизора,
# экран горизонтальный, первый уровень проходится с пульта, а после ответа
# фокус сам встаёт на «Дальше». По дороге снимает скриншоты 1920×1080 для
# страницы приложения (раздел Android TV в Google Play).
#
# Запуск: bash mobile/vnxmath/tool/emulator-smoke-tv.sh <путь к APK>
set -u

APK=${1:?нужен путь к APK}
OUT=smoke-tv
PKG=com.vnxapps.math
ACTIVITY=com.vnxapps.vnxmath.MainActivity
mkdir -p "$OUT"
fail=0
n=0

summary() { printf '%s\n' "$*" >> "${GITHUB_STEP_SUMMARY:-/dev/null}"; echo "$*"; }

shot() {
  n=$((n + 1))
  adb exec-out screencap -p > "$OUT/tv-$(printf '%02d' "$n")-$1.png" 2>/dev/null
}

dump() {
  adb shell uiautomator dump /sdcard/ui.xml > /dev/null 2>&1
  adb shell cat /sdcard/ui.xml > "$OUT/ui.xml" 2>/dev/null
}

seen() {
  dump
  grep -qE "(text|content-desc)=\"[^\"]*($1)" "$OUT/ui.xml"
}

# Ждать надпись до ~20 секунд.
wait_for() {
  for _ in $(seq 1 10); do
    seen "$1" && return 0
    sleep 2
  done
  return 1
}

# Кнопка пульта: DPAD_UP 19, DOWN 20, LEFT 21, RIGHT 22, CENTER 23, BACK 4,
# цифры KEYCODE_0..9 — это 7..16.
key() {
  adb shell input keyevent "$@"
  sleep 1
}

digit() { key $((7 + $1)); }

summary "## vnxMATH на Android TV"
summary ""
if ! adb install -r "$APK" > "$OUT/install.txt" 2>&1; then
  cat "$OUT/install.txt"
  echo "::error::APK не установился на телевизор."
  exit 1
fi
summary "- установка: ок"

if adb shell dumpsys package "$PKG" | grep -q 'android.intent.category.LEANBACK_LAUNCHER'; then
  summary "- значок в лаунчере Android TV: есть"
else
  echo "::error::Нет LEANBACK_LAUNCHER: игру не будет видно на телевизоре."
  fail=1
fi

adb shell settings put system screen_off_timeout 600000
adb shell cmd locale set-app-locales "$PKG" --locales ru-RU > /dev/null 2>&1 || true
adb logcat -c
adb shell am start -W -a android.intent.action.MAIN \
  -c android.intent.category.LEANBACK_LAUNCHER -n "$PKG/$ACTIVITY" > "$OUT/start.txt" 2>&1
if ! wait_for 'Играть|Play'; then
  echo "::error::Главный экран не открылся."
  shot no-home
  fail=1
fi
shot home

size=$(python3 - "$OUT/tv-01-home.png" <<'PY'
import struct, sys
with open(sys.argv[1], "rb") as f:
    head = f.read(24)
w, h = struct.unpack(">II", head[16:24])
print(f"{w}x{h}")
PY
)
w=${size%x*}
h=${size#*x}
if [ "${w:-0}" -gt "${h:-0}" ]; then
  summary "- экран горизонтальный: $size"
else
  echo "::error::Экран не горизонтальный: $size"
  fail=1
fi
if seen 'Играть'; then summary "- язык интерфейса: русский"; else summary "- язык интерфейса: английский"; fi

# «Играть» выбрано сразу — «ОК».
key 23
if wait_for 'Уровень 1|Level 1'; then
  summary "- «ОК» на «Играть»: открылся первый уровень"
else
  echo "::error::«ОК» пульта не открыл первый уровень."
  shot no-level
  fail=1
fi
shot level1

# Ответ 10 цифрами пульта, потом стрелками до «Проверить»: вниз к ⌫, вправо
# через 0 и «ОК».
digit 1
digit 0
shot typed
key 20 20 20
key 22 22
shot check-focused
# Рамка фокуса переехала с «1» на «Проверить» — снимки обязаны отличаться.
if cmp -s "$OUT/tv-03-typed.png" "$OUT/tv-04-check-focused.png"; then
  echo "::error::После стрелок экран не изменился: рамки фокуса не видно."
  fail=1
else
  summary "- рамка фокуса видна и ходит за стрелками"
fi
key 23
if wait_for 'Верно!|Correct!'; then
  summary "- первый уровень пройден одним пультом"
  shot correct
else
  echo "::error::Ответ с пульта не принят."
  shot no-success
  fail=1
fi

# Фокус уже на «Дальше».
key 23
if wait_for 'Уровень 2|Level 2'; then
  summary "- «Дальше» выбрано само: второй уровень"
  shot level2
else
  echo "::error::После «Верно!» «ОК» не перевёл на следующий уровень."
  shot no-next
  fail=1
fi

# «Назад» — на главный, вниз до «Уровни» и «ОК».
key 4
sleep 1
key 20
key 23
if wait_for 'Уровни|Levels'; then
  shot levels
  summary "- список уровней открывается с пульта"
else
  echo "::error::Список уровней не открылся с пульта."
  fail=1
fi
key 4

adb shell ps -A -o PID,NAME > "$OUT/ps.txt" 2>&1
adb logcat -d -v time > "$OUT/logcat.txt" 2>&1
if ! grep -q "$PKG" "$OUT/ps.txt"; then
  echo "::error::Процесс приложения не жив в конце прогона."
  fail=1
fi
crashes=$(grep -nE "FATAL EXCEPTION|ANR in $PKG|Fatal signal" "$OUT/logcat.txt" | head -20)
if [ -n "$crashes" ]; then
  echo "::error::В logcat есть падения."
  summary ""
  summary '```'
  summary "$crashes"
  summary '```'
  fail=1
fi

summary ""
summary "Скриншоты телевизора (для раздела Android TV в Google Play) — в артефакте screens-tv-…"
ls "$OUT"/*.png 2>/dev/null | sed 's#.*/#- #' >> "${GITHUB_STEP_SUMMARY:-/dev/null}"
exit $fail
