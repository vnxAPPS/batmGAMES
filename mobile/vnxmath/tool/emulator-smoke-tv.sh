#!/usr/bin/env bash
# Прогон vnxMATH на эмуляторе Android TV только пультом: «ОК», стрелки и
# цифры, без касаний экрана. Проверяет, что игра есть в лаунчере телевизора,
# экран горизонтальный, первый уровень проходится с пульта, а после ответа
# фокус сам встаёт на «Дальше». По дороге снимает скриншоты 1920×1080 для
# страницы приложения (раздел Android TV в Google Play).
#
# Запуск: bash mobile/vnxmath/tool/emulator-smoke-tv.sh <путь к APK>
# Язык приложения — VNX_LOCALE (по умолчанию ru-RU; ещё en-US и tr-TR —
# для скриншотов страниц Play на этих языках).
set -u

APK=${1:?нужен путь к APK}
OUT=smoke-tv
LOCALE=${VNX_LOCALE:-ru-RU}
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

# Кнопка пульта: DPAD_UP 19, DOWN 20, LEFT 21, RIGHT 22, CENTER 23, BACK 4,
# цифры KEYCODE_0..9 — это 7..16.
key() {
  adb shell input keyevent "$@"
  sleep 1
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
adb shell cmd locale set-app-locales "$PKG" --locales "$LOCALE" > /dev/null 2>&1 || true
adb logcat -c
adb shell am start -W -a android.intent.action.MAIN \
  -c android.intent.category.LEANBACK_LAUNCHER -n "$PKG/$ACTIVITY" > "$OUT/start.txt" 2>&1
if ! wait_for 'Играть|Play|Oyna'; then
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
if seen 'Играть'; then summary "- язык интерфейса: русский"
elif seen 'Oyna'; then summary "- язык интерфейса: турецкий"
else summary "- язык интерфейса: английский"; fi
case $LOCALE in
  ru-*) seen 'Играть' || { echo "::error::Интерфейс не на русском ($LOCALE)."; fail=1; } ;;
  tr-*) seen 'Oyna' || { echo "::error::Интерфейс не на турецком ($LOCALE)."; fail=1; } ;;
  en-*) seen 'Play' || { echo "::error::Интерфейс не на английском ($LOCALE)."; fail=1; } ;;
esac

# Первой выбрана загадка дня — «ОК» её открывает, «Назад» возвращает.
key 23
if wait_for 'Проверить|Check|Kontrol et'; then
  summary "- «ОК» на загадке дня: загадка открылась"
  shot daily
else
  echo "::error::«ОК» пульта не открыл загадку дня."
  shot no-daily
  fail=1
fi
key 4
sleep 1

# Стрелка вниз — «Играть», «ОК».
key 20
key 23
if wait_for 'Уровень 1|Level 1|Seviye 1'; then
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
if cmp -s "$OUT"/tv-*-typed.png "$OUT"/tv-*-check-focused.png; then
  echo "::error::После стрелок экран не изменился: рамки фокуса не видно."
  fail=1
else
  summary "- рамка фокуса видна и ходит за стрелками"
fi
key 23
if wait_for 'Верно!|Correct!|Doğru!'; then
  summary "- первый уровень пройден одним пультом"
  shot correct
else
  echo "::error::Ответ с пульта не принят."
  shot no-success
  fail=1
fi

# Фокус уже на «Дальше».
key 23
if wait_for 'Уровень 2|Level 2|Seviye 2'; then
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
if wait_for 'Уровни|Levels|Seviyeler'; then
  shot levels
  summary "- список уровней открывается с пульта"
else
  echo "::error::Список уровней не открылся с пульта."
  fail=1
fi
key 4

# vnxAIRconnect: «Настройки» → vnxAIRconnect. Два «телефона» подключаются к
# серверу внутри приложения через проброс порта и вписывают числа, «ОК» на
# пульте начинает игру, ведущий переходит ко второй загадке с телефона.
sleep 1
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
    node mobile/vnxmath/tool/connect-phones.mjs 55555 > "$OUT/phones.log" 2>&1 &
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
      if wait_for 'Загадка 1 из|Riddle 1 of|Bilmece 1 /'; then
        shot connect-riddle
        if wait_for 'Первым верно|First correct|Никто не ответил|Nobody got|İlk doğru|Kimse doğru'; then
          summary "- «ОК» на пульте начал игру, числа с телефонов приняты, итог раунда"
          shot connect-result
          if wait_for 'Загадка 2 из|Riddle 2 of|Bilmece 2 /'; then
            summary "- ведущий перешёл ко второй загадке со своего телефона"
            shot connect-riddle2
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
      summary "- телефоны получили итог раунда и вторую загадку"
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
