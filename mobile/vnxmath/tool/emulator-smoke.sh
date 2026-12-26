#!/usr/bin/env bash
# Прогон vnxMATH на эмуляторе: ставит APK, проходит первый уровень так, как
# это сделал бы человек (кнопка «Играть», цифры, «Проверить»), открывает
# подсказку и список уровней. По дороге снимает скриншоты — они же годятся
# для страницы приложения в Google Play.
#
# Падает, если APK не ставится, нужная кнопка не нашлась, верный ответ не
# принят или в logcat есть падение приложения.
#
# Запуск: bash apps/vnxmath/tool/emulator-smoke.sh <путь к APK>
# Язык приложения — VNX_LOCALE (по умолчанию ru-RU; ещё en-US и tr-TR —
# для скриншотов страниц Play на этих языках).
set -u

APK=${1:?нужен путь к APK}
OUT=smoke
LOCALE=${VNX_LOCALE:-ru-RU}
PKG=com.vnxapps.math
ACTIVITY=com.vnxapps.vnxmath.MainActivity
mkdir -p "$OUT"
fail=0
n=0

summary() { printf '%s\n' "$*" >> "${GITHUB_STEP_SUMMARY:-/dev/null}"; echo "$*"; }

shot() {
  n=$((n + 1))
  adb exec-out screencap -p > "$OUT/$(printf '%02d' "$n")-$1.png" 2>/dev/null
}

# Снимок разметки экрана. Старый файл сначала удаляем: если uiautomator не
# успел (бывает на экране с бегущим таймером), читать прошлый экран нельзя.
dump() {
  adb shell rm -f /sdcard/ui.xml > /dev/null 2>&1
  adb shell uiautomator dump /sdcard/ui.xml > /dev/null 2>&1
  adb shell cat /sdcard/ui.xml > "$OUT/ui.xml" 2>/dev/null || : > "$OUT/ui.xml"
}

# Нажать элемент, у которого text или content-desc подходит под регулярное
# выражение $1: целиком, если $2 = exact, иначе где угодно в подписи.
# Кликабельные элементы — в первую очередь: иначе можно попасть в текст с тем
# же словом, а не в кнопку. Flutter отдаёт подписи кнопок в content-desc.
tap() {
  local pattern=$1 mode=${2:-part} xy
  for _ in 1 2 3 4 5; do
    dump
    xy=$(python3 - "$OUT/ui.xml" "$pattern" "$mode" <<'PY'
import re, sys
xml, pattern, mode = sys.argv[1], sys.argv[2], sys.argv[3]
xml = open(xml, encoding="utf-8", errors="replace").read()
rx = re.compile(rf"(?:{pattern})")
hit = (lambda s: rx.fullmatch(s)) if mode == "exact" else (lambda s: rx.search(s))
found = []
for node in re.findall(r"<node [^>]*>", xml):
    a = dict(re.findall(r'([\w-]+)="([^"]*)"', node))
    names = [a.get("text", "").strip(), a.get("content-desc", "").strip()]
    if any(n and hit(n) for n in names) and a.get("enabled") != "false":
        x1, y1, x2, y2 = map(int, re.findall(r"\d+", a["bounds"]))
        found.append((a.get("clickable") != "true", (x1 + x2) // 2, (y1 + y2) // 2))
if found:
    _, x, y = sorted(found, key=lambda f: f[0])[0]
    print(x, y)
PY
)
    if [ -n "$xy" ]; then
      # shellcheck disable=SC2086
      adb shell input tap $xy
      sleep 1
      return 0
    fi
    sleep 2
  done
  echo "::error::Не нашёл на экране: $pattern"
  cp "$OUT/ui.xml" "$OUT/ui-missing-$n.xml" 2>/dev/null
  shot "missing"
  fail=1
  return 1
}

# Есть ли на экране текст по регулярному выражению; до трёх попыток.
seen() {
  for _ in 1 2 3; do
    dump
    grep -qE "(text|content-desc)=\"[^\"]*($1)" "$OUT/ui.xml" && return 0
    sleep 2
  done
  return 1
}

summary "## vnxMATH на эмуляторе"
summary ""
if ! adb install -r "$APK" > "$OUT/install.txt" 2>&1; then
  cat "$OUT/install.txt"
  echo "::error::APK не установился."
  exit 1
fi
summary "- установка: ок"

adb shell settings put system screen_off_timeout 600000
# Русский язык только для приложения (Android 13+): смена языка всей системы
# перезапускает её и ломает действие эмулятора. Не вышло — снимки будут на
# английском, проверки понимают оба языка.
adb shell cmd locale set-app-locales "$PKG" --locales "$LOCALE" > /dev/null 2>&1 || true
adb logcat -c
adb shell am start -W -n "$PKG/$ACTIVITY" > "$OUT/start.txt" 2>&1
sleep 10
shot home

if seen 'Играть'; then summary "- язык интерфейса: русский"
elif seen 'Oyna'; then summary "- язык интерфейса: турецкий"
else summary "- язык интерфейса: английский"; fi
case $LOCALE in
  ru-*) seen 'Играть' || { echo "::error::Интерфейс не на русском ($LOCALE)."; fail=1; } ;;
  tr-*) seen 'Oyna' || { echo "::error::Интерфейс не на турецком ($LOCALE)."; fail=1; } ;;
  en-*) seen 'Play' || { echo "::error::Интерфейс не на английском ($LOCALE)."; fail=1; } ;;
esac

# Загадка дня: карточка на главной открывает загадку, «Назад» — обратно.
if tap 'Загадка дня|Riddle of the day|Günün bilmecesi' && sleep 2 &&
  seen 'Проверить|Check|Kontrol et'; then
  summary "- загадка дня открывается с главной"
  shot daily
else
  echo "::error::Загадка дня не открылась."
  fail=1
fi
adb shell input keyevent 4
sleep 2

tap 'Играть|Play|Oyna' && sleep 2 && shot level1
tap '1' exact
tap '0' exact
shot typed
tap 'Проверить|Check|Kontrol et'
sleep 3
if seen 'Верно!|Correct!|Doğru!'; then
  summary "- первый уровень пройден: ответ 10 принят"
  shot correct
else
  echo "::error::Верный ответ не принят или экран успеха не показан."
  shot no-success
  fail=1
fi

tap 'Дальше|Next|Devam' && sleep 2 && shot level2
tap 'Подсказка|Hint|İpucu' && sleep 1 && shot hint
adb shell input keyevent 4
sleep 2
tap 'Уровни|Levels|Seviyeler' && sleep 2 && shot levels
adb shell input keyevent 4
sleep 1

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
summary "Скриншоты (1080×1920, годятся для Google Play) — в артефакте screens-…"
ls "$OUT"/*.png 2>/dev/null | sed 's#.*/#- #' >> "${GITHUB_STEP_SUMMARY:-/dev/null}"
exit $fail
