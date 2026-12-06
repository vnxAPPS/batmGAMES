# Общая картина batmGAMES: кто что делает

Над репозиторием работают несколько сессий Claude параллельно. Этот файл —
единая точка сверки: прочитать **до начала работы**, обновлять при изменении
плана. Он лежит в `contracts/`, а не в `docs/` (папка `docs/` публикуется как сайт).

Состояние на 2026-12-06.

## Ветки

| Ветка | Что в ней | Статус |
|---|---|---|
| `main` | vnxMATH 0.1, vnxLIGHT (PR #1, #2), сайт v3 | продакшн, сливает только владелец |
| `claude/batmgames-v4` | **платформа v4** + всё ниже, CI зелёный | ждёт слияния в `main` |
| `claude/vnxmath-tv-and-texts` | vnxMATH 0.2.0 (тексты, Android TV) | уже внутри v4 |
| `claude/vnxmath-achievements` | 6 достижений Play Games: картинки и текст, кода нет | уже внутри v4 |
| `claude/vnxlight-listing` | страница vnxLIGHT в Play | уже внутри v4 |
| `claude/vnxid-contract` | `contracts/vnxid-v1.md` | уже внутри v4 |
| `claude/games-roadmap` | `mobile/ROADMAP.md`, `mobile/PLATFORMS.md` | уже внутри v4 |
| `claude/vnxlogic` | **vnxLOGIC** (новая игра) поверх v4 | следующий PR после v4 |
| `claude/vnxmind-game`, `claude/vnxlight` | — | полностью в `main`, можно удалить |

**Новую работу начинать от `claude/batmgames-v4`** (или от `main` после его
слияния). Ветка от старого `main` разойдётся с v4 в `docs/` и `mobile/vnxmath/`.

## Что уже есть в v4 (не делать заново)

- **SDK `docs/_platform/batm.js`** — единственная точка связи игр с площадкой:
  `store` (localStorage + Telegram CloudStorage), `records`, `character`,
  `back`, `haptic`, `user()`, `lang`/`t()`, safe area. Тесты: `tests/platform/`.
  Ключи: локально `batm:<ключ>`, в облаке `rec_<slug>`, `char`, `progress`.
  Старые `batm_character`, `record_*`, `<slug>_best` переносятся один раз.
- **Каталог `docs/games.json`** (+ схема): типы `module` / `page` / `app`.
- **vnxMATH в вебе** (`docs/vnxmath/play/`, тип `app`): мост `lib/host/` — на
  Android/iOS заглушка, в вебе прогресс в облаке Telegram и рекорд.
- **iOS-проект vnxMATH** и CI: `platform-web`, `vnxmath-web`, `vnxmath-ios`,
  `vnxmath-android` (в том числе проверка «нет INTERNET» в APK).
- Новые игры Memory Palace и Orbital.
- В ветке `claude/vnxlogic`: **vnxLOGIC** (`mobile/vnxlogic`, `com.vnxapps.logic`) —
  тест на логику для Android, Android TV, iOS и веба, карточка в `games.json`,
  CI `vnxlogic-android` / `-ios` / `-web`. Без сети, как vnxMATH.

## Кто за что отвечает

| Область | Сессия | Правило |
|---|---|---|
| `docs/` (сайт, SDK, игры), `tests/`, веб и iOS vnxMATH, CI | платформа | — |
| `app/` (бот, `app/api/`, миграции), `contracts/vnxid-v1.md` | профиль vnxID | по контракту, флаги выключены по умолчанию |
| `mobile/` Android-сборки | только с решением владельца | vnxMATH в закрытом тесте, заявка в рабочую версию 13.12 |
| VPN-система (другой репозиторий) | никто из этих сессий | горячая система: только с предупреждением и планом отката |

**Стык профиля и игр — через `batm.js`.** Игры не ходят в API сами. Клиент
API (`batm.profile`, `batm.points`: заголовок `X-Telegram-Init-Data` из
`batm.tg.initData`, работа без сети и при выключенном API) добавляется в SDK
с тестами в `tests/platform/`, когда эндпоинты `/v1` будут готовы.

## Решения, которые уже приняты

1. **Направление связи с VPN — только VPN → batmGAMES** (контракт v1, §1):
   VPN-бот вызывает API batmGAMES с подписью HMAC; batmGAMES в VPN-систему
   не ходит, о подписках не знает. Показ статуса подписки в играх — это
   изменение контракта (v2), только по решению владельца.
2. **Telegram id — только из проверенной `initData`** (HMAC по алгоритму
   Telegram, `auth_date` не старше 24 часов), никогда из тела запроса.
3. **Мобильные приложения работают без сети**, пока владелец не решит иначе:
   в APK нет INTERNET (проверяет CI), в Play заявлено «данные не собираются».
   Привязка к профилю, Play Games и начисления из приложений — после выхода в
   рабочую версию и вместе с обновлением анкеты и политики (контракт, §10).
4. Ничего не деплоить и не включать флаги на сервере без владельца.

## Порядок слияния

1. Владелец сливает `claude/batmgames-v4` в `main` → сайт v4 и игры в боте.
2. Сессия профиля ведёт ветку от нового `main`: `app/api/`, миграция
   `003_vnxid.sql`, сценарии бота — всё за флагами, поведение бота без флагов
   не меняется.
3. Платформа добавляет клиент API в `batm.js`, когда появятся эндпоинты.
