/**
 * Праздничные темы: когда предложить и когда включить.
 *
 * Праздники описаны в docs/holidays.json (даты «MM-DD», один календарь на все
 * домены). За `announceDays` дней до начала вверху каталога появляется плашка
 * «Желаете окунуться в … атмосферу?». «Да» включает тему до конца праздника,
 * потом всё возвращается как было. «Нет, спасибо» запоминается на этот праздник
 * этого года — в следующем году плашка появится снова.
 *
 * Темы можно выбрать и вручную в шестерёнке в любой день: это отдельный выбор
 * игрока, праздничное предложение его не стирает.
 *
 * Вся логика дат — чистые функции от `now`; браузерная часть (localStorage)
 * внизу и тонкая.
 */

export const DECISIONS_KEY = 'batm:holidays';
export const DEFAULT_ANNOUNCE_DAYS = 7;

const DAY = 24 * 60 * 60 * 1000;

/** 'MM-DD' → { month (1..12), day }; null, если запись не похожа на дату. */
export function parseMonthDay(text) {
  const match = /^(\d{2})-(\d{2})$/.exec(String(text));
  if (!match) return null;
  const month = Number(match[1]);
  const day = Number(match[2]);
  const probe = new Date(2024, month - 1, day); // 2024 високосный: 02-29 допустим
  if (probe.getMonth() !== month - 1 || probe.getDate() !== day) return null;
  return { month, day };
}

/**
 * Проверка holidays.json. Возвращает список ошибок, пустой — всё в порядке.
 * `isTheme` передают снаружи, чтобы модуль не зависел от theme.js.
 */
export function validateHolidays(data, isTheme = () => true) {
  const errors = [];
  if (!data || typeof data !== 'object') return ['holidays.json is not an object'];
  if (data.version !== 1) errors.push('version must be 1');
  if (data.announceDays !== undefined
    && (!Number.isInteger(data.announceDays) || data.announceDays < 0 || data.announceDays > 60)) {
    errors.push('announceDays must be an integer 0..60');
  }
  if (!Array.isArray(data.holidays)) return [...errors, 'holidays must be a list'];
  const ids = new Set();
  for (const h of data.holidays) {
    const id = h?.id;
    if (typeof id !== 'string' || !/^[a-z0-9-]+$/.test(id)) { errors.push(`bad id ${id}`); continue; }
    if (ids.has(id)) errors.push(`${id}: duplicate id`);
    ids.add(id);
    if (!isTheme(h.theme)) errors.push(`${id}: unknown theme ${h.theme}`);
    if (!parseMonthDay(h.from)) errors.push(`${id}: bad from ${h.from}`);
    if (!parseMonthDay(h.to)) errors.push(`${id}: bad to ${h.to}`);
    if (typeof h.ask?.ru !== 'string' || typeof h.ask?.en !== 'string') {
      errors.push(`${id}: ask needs ru and en text`);
    }
  }
  return errors;
}

/**
 * Одно вхождение праздника, которое начинается в году `year`.
 * Если «до» раньше «от» (Новый год), конец приходится на следующий год.
 * `end` — первый момент после праздника (полночь следующего дня).
 */
export function occurrence(holiday, year) {
  const from = parseMonthDay(holiday.from);
  const to = parseMonthDay(holiday.to);
  if (!from || !to) return null;
  const wraps = to.month < from.month || (to.month === from.month && to.day < from.day);
  return {
    holiday,
    key: `${holiday.id}:${year}`,
    start: new Date(year, from.month - 1, from.day),
    end: new Date(wraps ? year + 1 : year, to.month - 1, to.day + 1),
  };
}

/**
 * Какие праздники сейчас предлагаются или идут.
 * Каждый элемент: { holiday, key, start, end, offerFrom, phase: 'soon' | 'on' }.
 * Порядок — по началу праздника, ближайший первым.
 */
export function currentHolidays(holidays, now, announceDays = DEFAULT_ANNOUNCE_DAYS) {
  const year = now.getFullYear();
  const found = [];
  for (const holiday of holidays) {
    for (const y of [year - 1, year, year + 1]) {
      const occ = occurrence(holiday, y);
      if (!occ) continue;
      const offerFrom = new Date(occ.start.getTime() - announceDays * DAY);
      if (now >= offerFrom && now < occ.end) {
        found.push({ ...occ, offerFrom, phase: now < occ.start ? 'soon' : 'on' });
      }
    }
  }
  return found.sort((a, b) => a.start - b.start);
}

/**
 * Что делать сейчас, зная прошлые ответы игрока.
 *   offer    — праздник, про который ещё не спрашивали (показать плашку);
 *   accepted — праздник, который игрок включил (применить тему).
 * `decisions`: { 'newyear:2026': 'yes' | 'no' }.
 */
export function holidayState({ holidays = [], now = new Date(), decisions = {},
  announceDays = DEFAULT_ANNOUNCE_DAYS } = {}) {
  const current = currentHolidays(holidays, now, announceDays);
  return {
    offer: current.find((item) => !decisions[item.key]) ?? null,
    accepted: current.find((item) => decisions[item.key] === 'yes') ?? null,
  };
}

/**
 * «Сегодня» для проверки: `?today=2026-12-15` подменяет дату, чтобы увидеть
 * праздничное предложение в любой день. Без параметра или с мусором — настоящая дата.
 */
export function nowFromSearch(search = '', real = new Date()) {
  const raw = new URLSearchParams(search).get('today');
  const match = /^(\d{4})-(\d{2})-(\d{2})$/.exec(raw ?? '');
  if (!match) return real;
  const [year, month, day] = match.slice(1).map(Number);
  const date = new Date(year, month - 1, day, 12);
  return date.getMonth() === month - 1 && date.getDate() === day ? date : real;
}

// ── Браузерная часть ─────────────────────────────────────────────

export function readDecisions(storage = globalThis.localStorage) {
  try {
    const parsed = JSON.parse(storage?.getItem(DECISIONS_KEY) ?? '{}');
    if (!parsed || typeof parsed !== 'object' || Array.isArray(parsed)) return {};
    return Object.fromEntries(
      Object.entries(parsed).filter(([, v]) => v === 'yes' || v === 'no'),
    );
  } catch {
    return {};
  }
}

/** Запомнить ответ. Старые ответы (прошлых лет) заодно чистятся. */
export function saveDecision(key, answer, { storage = globalThis.localStorage,
  now = new Date() } = {}) {
  if (answer !== 'yes' && answer !== 'no') return readDecisions(storage);
  const keep = [now.getFullYear() - 1, now.getFullYear(), now.getFullYear() + 1].map(String);
  const decisions = Object.fromEntries(
    Object.entries(readDecisions(storage)).filter(([k]) => keep.includes(k.split(':')[1])),
  );
  decisions[key] = answer;
  try { storage?.setItem(DECISIONS_KEY, JSON.stringify(decisions)); } catch { /* приватный режим */ }
  return decisions;
}

export async function loadHolidays(url) {
  try {
    const response = await fetch(url, { cache: 'no-cache' });
    if (!response.ok) return null;
    return await response.json();
  } catch {
    return null;
  }
}

/** Состояние для текущей страницы; без holidays.json — «ничего не предлагать». */
export function currentHolidayState(data, { now = new Date(), storage = globalThis.localStorage } = {}) {
  if (!data || !Array.isArray(data.holidays)) return { offer: null, accepted: null };
  return holidayState({
    holidays: data.holidays,
    now,
    decisions: readDecisions(storage),
    announceDays: data.announceDays ?? DEFAULT_ANNOUNCE_DAYS,
  });
}
