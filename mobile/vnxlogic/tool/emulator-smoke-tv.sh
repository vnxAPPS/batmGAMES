#!/usr/bin/env bash
# Прогон vnxLOGIC на эмуляторе Android TV только пультом: «ОК», стрелки и
# «Назад», без касаний экрана. Проверяет, что игра есть в лаунчере
# телевизора, экран горизонтальный, тест начинается с пульта и ответ
# выбирается стрелками и «ОК». По дороге снимает скриншоты 1920×1080 для
# страницы приложения (раздел Android TV в Google Play).
#
# Запуск: bash mobile/vnxlogic/tool/emulator-smoke-tv.sh <путь к APK>
# Язык приложения — VNX_LOCALE (по умолчанию ru-RU; ещё en-US и tr-TR —
# для скриншотов страниц Play на этих языках).
set -u

APK=${1:?нужен путь к APK}
OUT=smoke-tv
LOCALE=${VNX_LOCALE:-ru-RU}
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

# Снимок разметки экрана. Старый файл сначала удаляем: если uiautomator не
# успел (бывает на экране с бегущим таймером), читать прошлый экран нельзя.
dump() {
  adb shell rm -f /sdcard/ui.xml > /dev/null 2>&1
  adb shell uiautomator dump /sdcard/ui.xml > /dev/null 2>&1
  adb shell cat /sdcard/ui.xml > "$OUT/ui.xml" 2>/dev/null || : > "$OUT/ui.xml"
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

# Нажать касанием элемент, у которого text или content-desc подходит под
# регулярное выражение (для мест, где путь пультом не проверяем).
tap_ui() {
  local xy
  dump
  xy=$(python3 - "$OUT/ui.xml" "$1" <<'PY'
import re, sys
xml = open(sys.argv[1], encoding="utf-8", errors="replace").read()
rx = re.compile(sys.argv[2])
for node in re.findall(r"<node [^>]*>", xml):
    a = dict(re.findall(r'([\w-]+)="([^"]*)"', node))
    if any(rx.search(a.get(k, "")) for k in ("text", "content-desc")):
        x1, y1, x2, y2 = map(int, re.findall(r"\d+", a["bounds"]))
        print((x1 + x2) // 2, (y1 + y2) // 2)
        break
PY
)
  [ -n "$xy" ] || return 1
  # shellcheck disable=SC2086
  adb shell input tap $xy
  sleep 2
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
adb shell cmd locale set-app-locales "$PKG" --locales "$LOCALE" > /dev/null 2>&1 || true
adb logcat -c
adb shell am start -W -a android.intent.action.MAIN \
  -c android.intent.category.LEANBACK_LAUNCHER -n "$PKG/$ACTIVITY" > "$OUT/start.txt" 2>&1
if ! wait_for 'Пройти тест|Take the test|Teste başla'; then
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
if seen 'Пройти тест'; then summary "- язык интерфейса: русский"
elif seen 'Teste başla'; then summary "- язык интерфейса: турецкий"
else summary "- язык интерфейса: английский"; fi
case $LOCALE in
  ru-*) seen 'Пройти тест' || { echo "::error::Интерфейс не на русском ($LOCALE)."; fail=1; } ;;
  tr-*) seen 'Teste başla' || { echo "::error::Интерфейс не на турецком ($LOCALE)."; fail=1; } ;;
  en-*) seen 'Take the test' || { echo "::error::Интерфейс не на английском ($LOCALE)."; fail=1; } ;;
esac

# «Пройти тест» выбрано сразу — «ОК».
key 23
if wait_for 'Вопрос 1 из|Question 1 of|Soru 1 /'; then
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
if wait_for 'Верно!|Correct!|Неверно|Incorrect|Doğru!|Yanlış'; then
  summary "- ответ пультом: сразу «Верно» или «Неверно»"
  shot feedback
  if ! seen 'Верно!|Correct!|Doğru!'; then
    if seen 'Попробовать ещё раз|Try again|Bir daha dene'; then key 20; fi
    key 23
    sleep 1
    if wait_for 'Верный ответ|Right answer|Doğru cevap'; then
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
if wait_for 'Вопрос 2 из|Question 2 of|Soru 2 /'; then
  summary "- «Дальше» с пульта: второй вопрос"
  shot question2
else
  echo "::error::Ответ с пульта не принят."
  shot no-answer
  fail=1
fi

# «Назад» спрашивает, выйти ли; «Остаться» выбрано, вниз — «Выйти».
key 4
if wait_for 'Выйти из теста|Leave the test|Testten çıkılsın'; then
  summary "- «Назад» в тесте спрашивает подтверждение"
  shot leave
  key 20
  key 23
else
  echo "::error::Нет вопроса перед выходом из теста."
  fail=1
fi
if wait_for 'Пройти тест|Take the test|Teste başla'; then
  key 20
  key 23
  if wait_for 'Закон тождества|Law of identity|Özdeşlik ilkesi'; then
    summary "- тренировка открывается с пульта"
    shot training
  else
    echo "::error::Тренировка не открылась с пульта."
    fail=1
  fi
fi
key 4
sleep 2

# vnxAIRconnect: «Настройки» → vnxAIRconnect. Два «телефона» подключаются к
# серверу внутри приложения через проброс порта, «ОК» на пульте начинает
# игру, телефоны отвечают, телевизор показывает итог раунда.
if tap_ui 'Настройки|Settings|Ayarlar' && wait_for 'vnxAIRconnect'; then
  tap_ui 'vnxAIRconnect'
  # Пока телефонов нет, кнопка пишет «Ждём игроков…».
  if wait_for 'Ждём игроков|Waiting for players|Oyuncular bekleniyor'; then
    summary "- vnxAIRconnect: QR-код и адрес для телефонов на экране"
    shot connect-lobby
    adb forward tcp:55555 tcp:55555 > /dev/null
    if curl -s --max-time 5 http://127.0.0.1:55555/ | grep -q 'vnx<b>AIR</b>connect'; then
      summary "- телевизор отдаёт телефонам страницу-пульт"
    else
      echo "::error::Телевизор не отдаёт страницу-пульт на порту 55555."
      fail=1
    fi
    node mobile/vnxlogic/tool/connect-phones.mjs 55555 > "$OUT/phones.log" 2>&1 &
    phones=$!
    case $LOCALE in
      en-*) p1=Anna p2=Ben ;;
      tr-*) p1='Ayşe' p2=Emre ;;
      *) p1='Аня' p2='Боря' ;;
    esac
    if wait_for "$p2" && wait_for "$p1"; then
      summary "- два телефона в лобби"
      shot connect-players
      key 23
      if wait_for 'Вопрос 1 из|Question 1 of|Soru 1 /'; then
        shot connect-question
        if wait_for 'Первым верно|First correct|Никто не ответил|Nobody got|İlk doğru|Kimse doğru'; then
          summary "- «ОК» на пульте начал игру, ответы с телефонов приняты, итог раунда"
          shot connect-result
          # Ведущий жмёт «Дальше» на телефоне — пульт не нужен.
          if wait_for 'Вопрос 2 из|Question 2 of|Soru 2 /'; then
            summary "- ведущий перешёл ко второму вопросу со своего телефона"
            shot connect-question2
          else
            echo "::error::«Дальше» с телефона ведущего не сработало."
            fail=1
          fi
        else
          echo "::error::Итог раунда vnxAIRconnect не показан."
          fail=1
        fi
      else
        echo "::error::Игра vnxAIRconnect не началась с пульта."
        fail=1
      fi
    else
      echo "::error::Телефоны не появились в лобби vnxAIRconnect."
      fail=1
    fi
    if wait $phones; then
      summary "- телефоны получили итог раунда и второй вопрос"
    else
      echo "::error::Телефоны vnxAIRconnect: $(tail -3 "$OUT/phones.log" | tr '\n' ' ')"
      fail=1
    fi
    key 4
  else
    echo "::error::Экран vnxAIRconnect не открылся."
    fail=1
  fi
else
  echo "::error::Нет пункта vnxAIRconnect в настройках."
  fail=1
fi

# «О приложении» показывает версию и номер сборки: по ним сразу видно, что
# стоит на устройстве (сборка старого кода из другой ветки с номером
# побольше встаёт поверх новой как «обновление»).
key 4
sleep 2
if tap_ui 'О приложении|About|Uygulama hakkında' && wait_for 'Версия [0-9]|Version [0-9]|Sürüm [0-9]'; then
  ver=$(grep -oE '(Версия|Version) [0-9][^"]*' "$OUT/ui.xml" | head -1)
  summary "- «О приложении»: $ver"
  shot about
  key 4
else
  echo "::error::В «О приложении» не видно версии сборки."
  fail=1
fi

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
summary "Скриншоты телевизора (для раздела Android TV в Google Play) — в артефакте screens-tv-…"
ls "$OUT"/*.png 2>/dev/null | sed 's#.*/#- #' >> "${GITHUB_STEP_SUMMARY:-/dev/null}"
exit $fail
