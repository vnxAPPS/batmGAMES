#!/usr/bin/env bash
# Прогон vnxLOGIC на эмуляторе Android TV только пультом: «ОК», стрелки и
# «Назад», без касаний экрана. Проверяет, что игра есть в лаунчере
# телевизора, экран горизонтальный, тест начинается с пульта и ответ
# выбирается стрелками и «ОК». По дороге снимает скриншоты 1920×1080 для
# страницы приложения (раздел Android TV в Google Play).
#
# Запуск: bash mobile/vnxlogic/tool/emulator-smoke-tv.sh <путь к APK>
set -u

APK=${1:?нужен путь к APK}
OUT=smoke-tv
PKG=com.vnxapps.logic
ACTIVITY=com.vnxapps.vnxlogic.MainActivity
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


summary "## vnxLOGIC на Android TV"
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
if ! wait_for 'Пройти тест|Take the test'; then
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
if seen 'Пройти тест'; then summary "- язык интерфейса: русский"; else summary "- язык интерфейса: английский"; fi

# «Пройти тест» выбрано сразу — «ОК».
key 23
if wait_for 'Вопрос 1 из|Question 1 of'; then
  summary "- «ОК» на «Пройти тест»: открылся первый вопрос"
  shot question1
else
  echo "::error::Тест не открылся с пульта."
  shot no-test
  fail=1
fi

# Стрелками вниз до вариантов, «ОК» выбирает.
key 20 20 20 20 20 20
shot option-focused
key 23
sleep 2
# Сразу ответ. Верно — фокус на «Дальше». Неверно — на «Попробовать ещё
# раз»; вниз — «Показать ответ», «ОК» — разбор, фокус на «Дальше».
if wait_for 'Верно!|Correct!|Неверно|Incorrect'; then
  summary "- ответ пультом: сразу «Верно» или «Неверно»"
  shot feedback
  if ! seen 'Верно!|Correct!'; then
    if seen 'Попробовать ещё раз|Try again'; then key 20; fi
    key 23
    sleep 1
    if wait_for 'Верный ответ|Right answer'; then
      summary "- «Показать ответ» с пульта: ответ и разбор"
      shot answer-shown
    else
      echo "::error::Ответ не показался с пульта."
      fail=1
    fi
  fi
  key 23
else
  echo "::error::После ответа с пульта нет «Верно» или «Неверно»."
  shot no-feedback
  fail=1
fi
if wait_for 'Вопрос 2 из|Question 2 of'; then
  summary "- «Дальше» с пульта: второй вопрос"
  shot question2
else
  echo "::error::Ответ с пульта не принят."
  shot no-answer
  fail=1
fi

# «Назад» спрашивает, выйти ли; «Остаться» выбрано, вниз — «Выйти».
key 4
if wait_for 'Выйти из теста|Leave the test'; then
  summary "- «Назад» в тесте спрашивает подтверждение"
  shot leave
  key 20
  key 23
else
  echo "::error::Нет вопроса перед выходом из теста."
  fail=1
fi
if wait_for 'Пройти тест|Take the test'; then
  key 20
  key 23
  if wait_for 'Закон тождества|Law of identity'; then
    summary "- тренировка открывается с пульта"
    shot training
  else
    echo "::error::Тренировка не открылась с пульта."
    fail=1
  fi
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
