# 🕹 batmGAMES

Игровая платформа в Telegram — аналог Яндекс.Игры.

## 🎮 Возможности

- Конструктор персонажа Roblox-стиль
- Мини-игры прямо в Telegram (Mini Apps)
- Единый профиль игрока
- Рекорды и достижения
- SDK для разработки новых игр

## 🏗 Архитектура

```
/app           — Telegram-бот (Python, aiogram 3)
/docs          — сайт игр (GitHub Pages: https://vnxapps.github.io/batmGAMES/)
  games.json   — каталог: единственное место, где описана игра
  index.html   — витрина, строится из games.json
  play.html    — общий плеер для canvas-игр (play.html?game=<slug>)
  /_platform   — batm.js (SDK v4), catalog.js, platform.js (оболочка игр)
  /_games      — canvas-игры, по одному модулю на игру
  /character   — конструктор персонажа
  /territory   — «Битва за территорию» (отдельная страница)
  /vnxmath/play — vnxMATH, веб-сборка Flutter (тип app)
/mobile        — нативные игры для Google Play (Flutter), см. mobile/README.md
  /vnxmath     — vnxMATH: математические загадки
  /vnxlight    — vnxLIGHT: фонарик
/tests         — node --test (SDK, каталог) и Playwright-смоук всех игр
```

## 🚀 Запуск

```bash
# Бот
uv sync
uv run python -m app

# Сайт локально
python3 -m http.server -d docs 8080   # → http://localhost:8080/

# Тесты
node --test tests/platform/*.test.mjs
node --test tests/e2e/smoke.test.mjs   # нужен Playwright с Chromium
```

В `.env` бота: `GAMES_BASE_URL=https://vnxapps.github.io/batmGAMES` (без `/games`).

## ➕ Как добавить игру

1. **Canvas-игра:** модуль `docs/_games/<slug>.js` по Game API
   (см. `docs/_games/DEVELOPER_GUIDE.md`) и запись в `docs/games.json`
   с `"type": "module"`.
2. **Отдельная страница:** папка `docs/<slug>/` и запись с `"type": "page"`, `"url": "<slug>/"`.
3. **Приложение (Flutter web):** сборка в `docs/<slug>/play/` и запись с `"type": "app"`.

Статус `soon` показывает карточку «Скоро», `hidden` прячет игру. CI проверяет
каталог, ссылки и запускает каждую игру в браузере.

### Темы площадки

Меняется только интерфейс: каталог, стартовый и финальный экраны, настройки.
Игры рисуют на холсте своими цветами и темами не управляются.

| Тема | id | Где включается |
|---|---|---|
| Тёмная | `dark` | по умолчанию |
| Светлая | `light` | шестерёнка в каталоге или `?theme=light` |
| Новогодняя | `newyear` | шестерёнка или `?theme=newyear` |
| Матрица | `matrix` | `games.helloneo.uk` по умолчанию, `?theme=matrix` |

- `docs/_platform/themes.css` — токены всех тем; цвета интерфейса выводятся из
  них через `color-mix`, поэтому новая тема — один блок в этом файле.
- `docs/_platform/theme.js` — выбор темы: `?theme=` → выбор игрока (localStorage,
  ключ `batm:theme`) → тема домена → схема Telegram → тёмная.
- `docs/hosts.json` — тема и порядок игр на каждый домен. Порядок — это slug'и,
  которые идут первыми; остальные игры остаются как в `games.json`.
- Шестерёнка есть только в каталоге. Выбранная тема действует и в играх.
- «Матрица» оформлена по сайту vnxMATRIX: цифровой дождь из катаканы
  (`docs/_platform/matrix-rain.js`, порт `MatrixRain.tsx`), вордмарк в
  JetBrains Mono Bold с мигающим `_`, вуаль и световые пятна сверху, слоган-бейдж.
  Дождь идёт только на этой теме, ставится на паузу в фоне и не запускается при
  `prefers-reduced-motion`. Яркость и частоту кадров задаёт `rainSettings()`.
- «Новогодняя» — снегопад на готовой библиотеке [tsParticles](https://github.com/tsparticles/tsparticles)
  (MIT, `docs/_platform/vendor/`, лежит у нас, без сторонних CDN): кристаллы трёх
  видов и мягкие точки разного размера плавно падают, покачиваются, вращаются и
  разлетаются от курсора. Настройки — `snowOptions()` в `docs/_platform/snow.js`.
  Грузится только на этой теме, не запускается при `prefers-reduced-motion`.
- Эффекты тем подключает `docs/_platform/theme-effects.js`: тема сменилась —
  старый эффект остановился, новый запустился. Новый праздник — тема в `themes.css`
  и `theme.js` плюс одна строка в `EFFECTS`.
- Каталог: вкладки «Все», «Новинки» и категории, которые есть в `games.json`.
  Все карточки одного размера, сетка 2/3/4/5 колонок по ширине экрана.
  Логотип игры берётся из `icon` (например, знак vnxMATH), иначе из `emoji`.
  Шрифты Manrope и Unbounded лежат в `docs/_platform/fonts/` (SIL OFL).

## 🔧 SDK

```javascript
import batm from './_platform/batm.js';

await batm.init({ headerColor: '#05070c' });   // Telegram: ready, expand, цвета, safe area
batm.records.save('runner', 1250);             // лучший результат, синхронизируется с Telegram CloudStorage
batm.character.get();                          // персонаж игрока
batm.store.set('progress', { level: 3 });      // любые данные игры (до 4 КБ на ключ в облаке)
batm.back.show(() => history.back());          // нативная кнопка «Назад» Telegram
batm.haptic('success');
batm.t({ ru: 'Привет', en: 'Hello' });         // язык из Telegram или браузера
```

---

**Бот**: [@batmGAMES_bot](https://t.me/batmGAMES_bot)  
**Разработчики**: [vnxAPPS](https://github.com/vnxAPPS)
