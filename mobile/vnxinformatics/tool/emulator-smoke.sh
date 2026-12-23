#!/usr/bin/env bash
# Прогон vnxINFORMATICS на эмуляторе: ставит APK, решает загадку дня, проходит
# викторину «Вперемешку» из 10 вопросов так, как это сделал бы человек
# (каждый раз нажимает первый вариант), открывает разбор, затем режим
# «Правда или миф». По дороге снимает скриншоты — они же годятся для
# страницы приложения в Google Play.
#
# Падает, если APK не ставится, нужная кнопка не нашлась, викторина не
# дошла до результата или в logcat есть падение приложения.
#
# Запуск: bash mobile/vnxinformatics/tool/emulator-smoke.sh <путь к APK>
set -u

APK=${1:?нужен путь к APK}
OUT=smoke
PKG=com.vnxapps.informatics
ACTIVITY=com.vnxapps.vnxinformatics.MainActivity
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

# Найти на экране элемент, у которого text или content-desc подходит под
# одно из регулярных выражений (в порядке приоритета). Печатает «номер x y»
# первого найденного выражения или ничего. Кликабельные — в первую очередь.
# Flutter отдаёт подписи кнопок в content-desc.
find_ui() {
  python3 - "$OUT/ui.xml" "$@" <<'PY'
import re, sys
xml = open(sys.argv[1], encoding="utf-8", errors="replace").read()
nodes = [dict(re.findall(r'([\w-]+)="([^"]*)"', n)) for n in re.findall(r"<node [^>]*>", xml)]
for idx, pattern in enumerate(sys.argv[2:]):
    rx = re.compile(rf"(?:{pattern})")
    found = []
    for a in nodes:
        names = [a.get("text", "").strip(), a.get("content-desc", "").strip()]
        if any(n and rx.search(n) for n in names) and a.get("enabled") != "false":
            x1, y1, x2, y2 = map(int, re.findall(r"\d+", a["bounds"]))
            found.append((a.get("clickable") != "true", (x1 + x2) // 2, (y1 + y2) // 2))
    if found:
        _, x, y = sorted(found, key=lambda f: f[0])[0]
        print(idx, x, y)
        break
PY
}

# Нажать элемент по регулярному выражению $1; ждёт до ~10 секунд.
tap() {
  local pattern=$1 r
  for _ in 1 2 3 4 5; do
    dump
    r=$(find_ui "$pattern")
    if [ -n "$r" ]; then
      # shellcheck disable=SC2086
      adb shell input tap ${r#* }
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

summary "## vnxINFORMATICS на эмуляторе"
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

if seen 'Выбери режим'; then summary "- язык интерфейса: русский"; else summary "- язык интерфейса: английский"; fi

# Загадка дня: ответ первым вариантом, потом «Готово».
tap 'Загадка дня|Riddle of the day' && sleep 2 && shot daily
tap '^(Вариант|Option) 1(:|$)'
sleep 2
if seen 'Верно!|Correct!'; then
  summary "- загадка дня: «Верно!» и разбор"
elif seen 'Неверно|Incorrect'; then
  summary "- загадка дня: «Неверно», можно ещё раз или показать ответ"
  tap '^(Показать ответ|Show answer)'
else
  echo "::error::В загадке дня после ответа нет «Верно» или «Неверно»."
  fail=1
fi
sleep 1
shot daily-answer
tap '^(Готово|Done)' && sleep 2 && shot home-daily-done

tap '^(Вперемешку|Mixed)' && sleep 2 && shot quiz-first
# Отвечаем первым вариантом. После ответа сразу «Верно!» с разбором или
# «Неверно» — тогда «Показать ответ»; потом «Дальше». Один снимок экрана на
# шаг: что есть на экране, то и нажимаем, пока не появится результат.
taps=0
feedback=0
for _ in $(seq 1 60); do
  dump
  r=$(find_ui 'Твой результат|Your result' \
    '^(Дальше|Next|К результату|See the result)' \
    '^(Показать ответ|Show answer)' \
    '^(Вариант|Option) 1(:|$)')
  [ -z "$r" ] && { sleep 2; continue; }
  step=${r%% *}
  [ "$step" = 0 ] && break
  # shellcheck disable=SC2086
  adb shell input tap ${r#* }
  sleep 1
  if [ "$step" = 3 ]; then
    taps=$((taps + 1))
    sleep 1
    if [ $feedback = 0 ]; then
      if seen 'Верно!|Correct!|Неверно|Incorrect'; then
        summary "- после ответа сразу «Верно» или «Неверно»"
        feedback=1
        shot quiz-feedback
      fi
    fi
    case $taps in
      4) shot quiz-4 ;;
      8) shot quiz-8 ;;
    esac
  fi
done
if [ $feedback = 0 ]; then
  echo "::error::После ответа в викторине нет «Верно» или «Неверно»."
  fail=1
fi
sleep 2
if seen 'Твой результат|Your result'; then
  summary "- викторина пройдена до конца: результат показан (нажатий: $taps)"
  shot result
else
  echo "::error::Викторина не дошла до экрана результата (нажатий: $taps)."
  shot no-result
  fail=1
fi
tap '^1\. ' && sleep 2 && shot review
adb shell input keyevent 4
sleep 2
shot home-best

# «Правда или миф» — последняя плитка, на телефоне может быть ниже края.
adb shell input swipe 540 1500 540 500 400
sleep 2
tap '^(Правда или миф|Fact or myth)' && sleep 2 && shot myths
if seen 'Правда или миф\?|Fact or myth\?'; then
  summary "- «Правда или миф»: утверждение и два ответа"
else
  echo "::error::В режиме «Правда или миф» нет вопроса «Правда или миф?»."
  fail=1
fi
adb shell input keyevent 4
sleep 2
tap '^(Выйти|Leave)$' && sleep 2

adb shell ps -A -o PID,NAME > "$OUT/ps.txt" 2>&1
adb logcat -d -v time > "$OUT/logcat.txt" 2>&1
if ! grep -q "$PKG" "$OUT/ps.txt"; then
  echo "::error::Процесс приложения не жив в конце прогона."
  fail=1
fi
# Память на эмуляторе — для ориентира по требованию Google Play (с 15.02.2027
# anon RSS + swap и память битмапов ниже P90 в Android vitals). Настоящие
# цифры — в Play Console, когда появятся пользователи.
mem=$(adb shell dumpsys meminfo "$PKG" 2>/dev/null | grep -E "TOTAL PSS:|TOTAL RSS:" | head -1 | tr -s ' ')
[ -n "$mem" ] && summary "- память приложения, КБ:$mem"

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
