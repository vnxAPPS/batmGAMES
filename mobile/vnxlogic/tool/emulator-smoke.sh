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
# Язык приложения — VNX_LOCALE (по умолчанию ru-RU; ещё en-US и tr-TR —
# для скриншотов страниц Play на этих языках).
set -u

APK=${1:?нужен путь к APK}
OUT=smoke
LOCALE=${VNX_LOCALE:-ru-RU}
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

summary "## vnxLOGIC на эмуляторе"
summary ""
if ! adb install -r "$APK" > "$OUT/install.txt" 2>&1; then
  cat "$OUT/install.txt"
  echo "::error::APK не установился."
  exit 1
fi
summary "- установка: ок"

adb shell settings put system screen_off_timeout 600000
adb shell cmd locale set-app-locales "$PKG" --locales "$LOCALE" > /dev/null 2>&1 || true
adb logcat -c
adb shell am start -W -n "$PKG/$ACTIVITY" > "$OUT/start.txt" 2>&1
sleep 10
shot home

if seen 'Пройти тест'; then summary "- язык интерфейса: русский"
elif seen 'Teste başla'; then summary "- язык интерфейса: турецкий"
else summary "- язык интерфейса: английский"; fi
case $LOCALE in
  ru-*) seen 'Пройти тест' || { echo "::error::Интерфейс не на русском ($LOCALE)."; fail=1; } ;;
  tr-*) seen 'Teste başla' || { echo "::error::Интерфейс не на турецком ($LOCALE)."; fail=1; } ;;
  en-*) seen 'Take the test' || { echo "::error::Интерфейс не на английском ($LOCALE)."; fail=1; } ;;
esac

tap 'Пройти тест|Take the test|Teste başla' && sleep 2 && shot test-first
# Отвечаем первым вариантом. После ответа сразу «Верно!» с разбором или
# «Неверно» — тогда «Показать ответ»; потом «Дальше». Один снимок экрана на
# шаг: что есть на экране, то и нажимаем, пока не появится результат.
taps=0
feedback=0
for _ in $(seq 1 90); do
  dump
  r=$(find_ui 'Твой результат|Your result|Sonucun' \
    '^(Дальше|Next|К результату|See the result|Devam|Sonuca git)' \
    '^(Показать ответ|Show answer|Cevabı göster)' \
    '^(Вариант|Option|Seçenek) 1(:|$)')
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
      if seen 'Верно!|Correct!|Неверно|Incorrect|Doğru!|Yanlış'; then
        summary "- после ответа сразу «Верно» или «Неверно»"
        feedback=1
        shot test-feedback
      fi
    fi
    case $taps in
      6) shot test-6 ;;
      11) shot test-11 ;;
      16) shot test-16 ;;
    esac
  fi
done
if [ $feedback = 0 ]; then
  echo "::error::После ответа в тесте нет «Верно» или «Неверно»."
  fail=1
fi
sleep 2
if seen 'Твой результат|Your result|Sonucun'; then
  summary "- тест пройден до конца: результат показан (нажатий: $taps)"
  shot result
else
  echo "::error::Тест не дошёл до экрана результата (нажатий: $taps)."
  shot no-result
  fail=1
fi
# Порядок рубрик в тесте случайный: первым в разборе может быть любая.
tap '^1\. (Закон|Исключ|Достаточ|Что следует|Правила силлогизма|Рыцари|Вопросы автора|Law|Non-|Excluded|Sufficient|What follows|Syllogism|Knights|Author|Özdeşlik|Çelişmezlik|Üçüncü|Yeter sebep|Ne çıkar|Kıyas|Şövalyeler|Yazarın)' && sleep 2 && shot review
adb shell input keyevent 4
sleep 2
shot home-best

# Учебник для новичков: оглавление и глава о четырёх законах.
tap 'Учебник логики|Logic textbook|Mantık ders kitabı' && sleep 2 && shot textbook
tap 'Четыре закона логики|The four laws of logic|Mantığın dört ilkesi' && sleep 2 && shot chapter-laws
adb shell input keyevent 4
sleep 1
adb shell input keyevent 4
sleep 2

# Первая рубрика всегда на экране; рыцари могут оказаться ниже края.
tap 'Тренировка|Practice|Alıştırma' && sleep 2 && shot training
tap 'Закон тождества|Law of identity|Özdeşlik ilkesi' && sleep 2 && shot lesson
tap 'К задачам|To the puzzles|Bulmacalara' && sleep 2 && shot identity
tap '^(Вариант|Option|Seçenek) 1(:|$)'
sleep 2
if seen 'Верно!|Correct!|Doğru!'; then
  summary "- тренировка: верный ответ — «Верно!» и разбор"
  shot correct
elif seen 'Неверно|Incorrect|Yanlış'; then
  summary "- тренировка: неверный ответ — «Неверно», можно ещё раз или показать ответ"
  shot incorrect
  tap '^(Показать ответ|Show answer|Cevabı göster)' && sleep 2 && shot answer-shown
else
  echo "::error::В тренировке после ответа нет «Верно» или «Неверно»."
  shot no-feedback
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
