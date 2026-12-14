/**
 * Темы площадки.
 *
 * Меняется только интерфейс: каталог, стартовый и финальный экраны, настройки,
 * профиль. Игры на холсте рисуют своими цветами и на темы не реагируют.
 *
 * Тема выбирается так (первое подходящее):
 *   1. `?theme=light|dark|newyear|halloween|spring|matrix` в адресе — для проверки и ссылок;
 *   2. праздник, который игрок включил на плашке (holidays.js), пока он идёт;
 *   3. выбор игрока, сохранённый в localStorage (шестерёнка в каталоге);
 *   4. тема домена из hosts.json — например, games.helloneo.uk всегда «матрица»;
 *   5. схема Telegram (light/dark), если домен не задан;
 *   6. тёмная.
 */

import { currentHolidayState } from './holidays.js';

export const STORAGE_KEY = 'batm:theme';
export const DEFAULT_THEME = 'dark';

/** Все темы площадки; id совпадают с блоками [data-theme] в themes.css. */
export const THEMES = [
  {
    id: 'dark',
    name: { ru: 'Тёмная', en: 'Dark' },
    header: '#05070c',
    swatch: ['#161d2b', '#ff7000'],
  },
  {
    id: 'light',
    name: { ru: 'Светлая', en: 'Light' },
    header: '#ffffff',
    swatch: ['#ffffff', '#e8590c'],
  },
  {
    id: 'newyear',
    name: { ru: 'Новогодняя', en: 'New Year' },
    header: '#06120c',
    swatch: ['#12301f', '#e0313f'],
  },
  {
    id: 'halloween',
    name: { ru: 'Хэллоуин', en: 'Halloween' },
    header: '#0d0614',
    swatch: ['#231234', '#ff7a1a'],
  },
  {
    id: 'spring',
    name: { ru: 'Весенняя', en: 'Spring' },
    header: '#fdeef4',
    swatch: ['#ffffff', '#e5367f'],
  },
  {
    id: 'matrix',
    name: { ru: 'Матрица', en: 'Matrix' },
    header: '#000000',
    swatch: ['#041a0d', '#00ff66'],
  },
];

const IDS = new Set(THEMES.map((t) => t.id));

export function isTheme(id) {
  return IDS.has(id);
}

export function themeMeta(id) {
  return THEMES.find((t) => t.id === id) || THEMES[0];
}

/**
 * Какая тема должна быть активной. Чистая функция: ничего не читает сама,
 * поэтому её проверяют юнит-тесты.
 */
export function resolveTheme({
  param = null, holiday = null, stored = null, hostTheme = null, telegram = null,
} = {}) {
  for (const candidate of [param, holiday, stored, hostTheme]) {
    if (isTheme(candidate)) return candidate;
  }
  return telegram === 'light' ? 'light' : DEFAULT_THEME;
}

/** Тема домена из hosts.json; null, если домен не описан. */
export function hostTheme(hosts, host) {
  const entry = hosts?.hosts?.[host];
  return isTheme(entry?.theme) ? entry.theme : null;
}

/** Порядок игр домена из hosts.json; пустой список, если не задан. */
export function hostOrder(hosts, host) {
  const order = hosts?.hosts?.[host]?.order;
  return Array.isArray(order) ? order.filter((slug) => typeof slug === 'string') : [];
}

/**
 * Переставить игры: сначала перечисленные в `order` (в том порядке), затем
 * остальные как были. Неизвестные slug'и в `order` пропускаются.
 */
export function orderGames(games, order = []) {
  if (!order.length) return [...games];
  const rank = new Map(order.map((slug, i) => [slug, i]));
  return games
    .map((game, i) => ({ game, i, r: rank.has(game.slug) ? rank.get(game.slug) : Infinity }))
    .sort((a, b) => (a.r - b.r) || (a.i - b.i))
    .map((x) => x.game);
}

/** Проверка hosts.json: строки вида { version: 1, hosts: { domain: { theme, order } } }. */
export function validateHosts(data) {
  const errors = [];
  if (!data || typeof data !== 'object') return ['hosts.json is not an object'];
  if (data.version !== 1) errors.push('version must be 1');
  const hosts = data.hosts;
  if (!hosts || typeof hosts !== 'object' || Array.isArray(hosts)) {
    return [...errors, 'hosts must be an object'];
  }
  for (const [host, entry] of Object.entries(hosts)) {
    if (!/^[a-z0-9.-]+$/i.test(host)) errors.push(`${host}: bad domain`);
    if (!entry || typeof entry !== 'object') { errors.push(`${host}: not an object`); continue; }
    if (entry.theme !== undefined && !isTheme(entry.theme)) {
      errors.push(`${host}: unknown theme ${entry.theme}`);
    }
    if (entry.order !== undefined) {
      if (!Array.isArray(entry.order) || entry.order.some((s) => typeof s !== 'string')) {
        errors.push(`${host}: order must be a list of slugs`);
      }
    }
  }
  return errors;
}

// ── Браузерная часть ─────────────────────────────────────────────

export function readStoredTheme(storage = globalThis.localStorage) {
  try {
    const value = storage?.getItem(STORAGE_KEY);
    return isTheme(value) ? value : null;
  } catch {
    return null;
  }
}

/** Применить тему к документу. `persist` — только когда выбирает игрок. */
export function applyTheme(id, { persist = false, root = globalThis.document?.documentElement,
  storage = globalThis.localStorage } = {}) {
  if (!isTheme(id) || !root) return null;
  root.dataset.theme = id;
  if (persist) {
    try { storage?.setItem(STORAGE_KEY, id); } catch { /* приватный режим */ }
  }
  return id;
}

export async function loadHosts(url) {
  try {
    const response = await fetch(url, { cache: 'no-cache' });
    if (!response.ok) return null;
    return await response.json();
  } catch {
    return null;
  }
}

/**
 * Тема для текущей страницы с учётом адреса, выбора игрока и домена.
 * Возвращает id применённой темы.
 */
export function initTheme({ hosts = null, holidays = null, now = new Date(),
  search = globalThis.location?.search ?? '', host = globalThis.location?.hostname ?? '',
  telegram = globalThis.Telegram?.WebApp?.colorScheme ?? null } = {}) {
  const param = new URLSearchParams(search).get('theme');
  const id = resolveTheme({
    param,
    holiday: currentHolidayState(holidays, { now }).accepted?.holiday.theme ?? null,
    stored: readStoredTheme(),
    hostTheme: hostTheme(hosts, host),
    telegram,
  });
  return applyTheme(id);
}
