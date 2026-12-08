#!/usr/bin/env bash
# Прогон vnxLOGIC на эмуляторе: ставит APK, проходит тест из 20 вопросов
# так, как это сделал бы человек (каждый раз нажимает первый вариант),
# открывает разбор, учебник, затем урок и задачу тренировки с объяснением. По дороге снимает
# скриншоты — они же годятся для страницы приложения в Google Play.
#
# Падает, если APK не ставится, нужная кнопка не нашлась, тест не дошёл до
# результата или в logcat есть падение приложения.
#
# Запуск: bash mobile/vnxlogic/tool/emulator-smoke.sh <путь к APK>
set -u

APK=${1:?нужен путь к APK}
OUT=smoke
PKG=com.vnxapps.logic
ACTIVITY=com.vnxapps.vnxlogic.MainActivity
mkdir -p "$OUT"
fail=0
n=0

summary() { printf '%s\n' "$*" >> "${GITHUB_STEP_SUMMARY:-/dev/null}"; echo "$*"; }

shot() {
  n=$((n + 1))
  adb exec-out screencap -p > "$OUT/$(printf '%02d' "$n")-$1.png" 2>/dev/null
}

dump() {
  adb shell uiautomator dump /sdcard/ui.xml > /dev/null 2>&1
  adb shell cat /sdcard/ui.xml > "$OUT/ui.xml" 2>/dev/null
}

# Нажать элемент, у которого text или content-desc подходит под регулярное
# выражение $1. Кликабельные элементы — в первую очередь. Flutter отдаёт
# подписи кнопок в content-desc.
tap() {
  local pattern=$1 xy
  for _ in 1 2 3 4 5; do
    dump
    xy=$(python3 - "$OUT/ui.xml" "$pattern" <<'PY'
import re, sys
xml, pattern = sys.argv[1], sys.argv[2]
xml = open(xml, encoding="utf-8", errors="replace").read()
rx = re.compile(rf"(?:{pattern})")
found = []
for node in re.findall(r"<node [^>]*>", xml):
    a = dict(re.findall(r'([\w-]+)="([^"]*)"', node))
    names = [a.get("text", "").strip(), a.get("content-desc", "").strip()]
    if any(n and rx.search(n) for n in names) and a.get("enabled") != "false":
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

seen() {
  dump
  grep -qE "(text|content-desc)=\"[^\"]*($1)" "$OUT/ui.xml"
}

summary "## vnxLOGIC на эмуляторе"
summary ""
if ! adb install -r "$APK" > "$OUT/install.txt" 2>&1; then
  cat "$OUT/install.txt"
  echo "::error::APK не установился."
  exit 1
fi
summary "- установка: ок"

adb shell settings put system screen_off_timeout 600000
adb shell cmd locale set-app-locales "$PKG" --locales ru-RU > /dev/null 2>&1 || true
adb logcat -c
adb shell am start -W -n "$PKG/$ACTIVITY" > "$OUT/start.txt" 2>&1
sleep 10
shot home

if seen 'Пройти тест'; then summary "- язык интерфейса: русский"; else summary "- язык интерфейса: английский"; fi

tap 'Пройти тест|Take the test' && sleep 2 && shot test-first
# Отвечаем первым вариантом, пока не появится результат. Нажатие, которое
# пришлось на смену вопроса, приложение не засчитывает — тогда просто
# нажимаем ещё раз; главное, чтобы тест дошёл до конца.
taps=0
for _ in $(seq 1 40); do
  if seen 'Твой результат|Your result'; then break; fi
  tap '^(Вариант|Option) 1(:|$)' || break
  taps=$((taps + 1))
  sleep 2
  case $taps in
    6) shot test-6 ;;
    11) shot test-11 ;;
    16) shot test-16 ;;
  esac
done
sleep 2
if seen 'Твой результат|Your result'; then
  summary "- тест пройден до конца: результат показан (нажатий: $taps)"
  shot result
else
  echo "::error::Тест не дошёл до экрана результата (нажатий: $taps)."
  shot no-result
  fail=1
fi
# Порядок рубрик в тесте случайный: первым в разборе может быть любая.
tap '^1\. (Закон|Исключ|Достаточ|Что следует|Правила силлогизма|Рыцари|Вопросы автора|Law|Non-|Excluded|Sufficient|What follows|Syllogism|Knights|Author)' && sleep 2 && shot review
adb shell input keyevent 4
sleep 2
shot home-best

# Учебник для новичков: оглавление и глава о четырёх законах.
tap 'Учебник логики|Logic textbook' && sleep 2 && shot textbook
tap 'Четыре закона логики|The four laws of logic' && sleep 2 && shot chapter-laws
adb shell input keyevent 4
sleep 1
adb shell input keyevent 4
sleep 2

# Первая рубрика всегда на экране; рыцари могут оказаться ниже края.
tap 'Тренировка|Practice' && sleep 2 && shot training
tap 'Закон тождества|Law of identity' && sleep 2 && shot lesson
tap 'К задачам|To the puzzles' && sleep 2 && shot identity
tap '^(Вариант|Option) 1(:|$)'
sleep 2
if seen 'Верно!|Не совсем|Correct!|Not quite'; then
  summary "- тренировка: после ответа показано объяснение"
  shot explanation
else
  echo "::error::В тренировке после ответа нет объяснения."
  shot no-explanation
  fail=1
fi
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
