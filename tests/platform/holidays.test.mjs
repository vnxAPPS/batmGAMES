import { describe, test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import {
  DECISIONS_KEY, currentHolidays, currentHolidayState, holidayState, occurrence,
  nowFromSearch, parseMonthDay, readDecisions, saveDecision, validateHolidays,
} from '../../docs/_platform/holidays.js';
import { THEMES, isTheme, resolveTheme } from '../../docs/_platform/theme.js';

const DOCS = join(dirname(fileURLToPath(import.meta.url)), '..', '..', 'docs');
const data = JSON.parse(readFileSync(join(DOCS, 'holidays.json'), 'utf8'));
const { holidays } = data;
const at = (y, m, d, h = 12, min = 0) => new Date(y, m - 1, d, h, min);
const keys = (now) => currentHolidays(holidays, now, data.announceDays).map((x) => x.key);

function fakeStorage(initial = {}) {
  const map = new Map(Object.entries(initial));
  return {
    getItem: (k) => (map.has(k) ? map.get(k) : null),
    setItem: (k, v) => { map.set(k, String(v)); },
    raw: map,
  };
}

describe('holidays.json', () => {
  test('файл корректен, а темы праздников существуют', () => {
    assert.deepEqual(validateHolidays(data, isTheme), []);
    assert.deepEqual(
      new Set(holidays.map((h) => h.id)),
      new Set(['newyear', 'halloween', 'womens-day']),
    );
    assert.equal(data.announceDays, 7, 'предлагаем за неделю');
    const themeIds = new Set(THEMES.map((t) => t.id));
    for (const h of holidays) assert.ok(themeIds.has(h.theme), `${h.id}: нет темы ${h.theme}`);
  });

  test('validateHolidays находит плохие записи', () => {
    const bad = {
      version: 1,
      announceDays: -1,
      holidays: [
        { id: 'a', theme: 'nope', from: '13-01', to: '02-30', ask: { ru: 'x' } },
        { id: 'a', theme: 'dark', from: '01-01', to: '01-02', ask: { ru: 'x', en: 'y' } },
        { id: 'Bad Id' },
      ],
    };
    const errors = validateHolidays(bad, isTheme).join('\n');
    assert.match(errors, /announceDays/);
    assert.match(errors, /a: unknown theme nope/);
    assert.match(errors, /a: bad from 13-01/);
    assert.match(errors, /a: bad to 02-30/);
    assert.match(errors, /a: ask needs ru and en/);
    assert.match(errors, /a: duplicate id/);
    assert.match(errors, /bad id Bad Id/);
    assert.deepEqual(validateHolidays(null), ['holidays.json is not an object']);
  });
});

describe('holidays: даты', () => {
  test('parseMonthDay принимает только настоящие даты', () => {
    assert.deepEqual(parseMonthDay('12-20'), { month: 12, day: 20 });
    assert.deepEqual(parseMonthDay('02-29'), { month: 2, day: 29 });
    for (const bad of ['1-1', '13-01', '02-30', '00-10', '', null, 'abcd']) {
      assert.equal(parseMonthDay(bad), null, String(bad));
    }
  });

  test('Новый год переходит через границу года', () => {
    const occ = occurrence(holidays.find((h) => h.id === 'newyear'), 2026);
    assert.equal(occ.key, 'newyear:2026');
    assert.deepEqual(occ.start, new Date(2026, 11, 20));
    assert.deepEqual(occ.end, new Date(2027, 0, 11), 'конец — полночь после 10 января');
  });

  test('Новый год: предложение с 13 декабря, праздник до конца 10 января', () => {
    assert.deepEqual(keys(at(2026, 12, 12, 23, 59)), []);
    assert.deepEqual(keys(at(2026, 12, 13, 0, 0)), ['newyear:2026']);
    assert.equal(currentHolidays(holidays, at(2026, 12, 15), 7)[0].phase, 'soon');
    assert.equal(currentHolidays(holidays, at(2026, 12, 20, 0, 0), 7)[0].phase, 'on');
    assert.deepEqual(keys(at(2027, 1, 5)), ['newyear:2026'], 'в январе это ещё праздник прошлого года');
    assert.deepEqual(keys(at(2027, 1, 10, 23, 59)), ['newyear:2026']);
    assert.deepEqual(keys(at(2027, 1, 11, 0, 0)), []);
  });

  test('Хэллоуин: с 18 октября предлагаем, 1 ноября последний день', () => {
    assert.deepEqual(keys(at(2026, 10, 17)), []);
    assert.deepEqual(keys(at(2026, 10, 18, 0, 0)), ['halloween:2026']);
    assert.deepEqual(keys(at(2026, 11, 1, 23, 59)), ['halloween:2026']);
    assert.deepEqual(keys(at(2026, 11, 2)), []);
  });

  test('8 Марта: с 27 февраля предлагаем, 9 марта последний день', () => {
    assert.deepEqual(keys(at(2026, 2, 26)), []);
    assert.deepEqual(keys(at(2026, 2, 27, 0, 0)), ['womens-day:2026']);
    assert.deepEqual(keys(at(2026, 3, 9, 23, 59)), ['womens-day:2026']);
    assert.deepEqual(keys(at(2026, 3, 10)), []);
  });

  test('в обычные дни ничего не предлагается', () => {
    for (const day of [at(2026, 6, 15), at(2026, 8, 1), at(2026, 4, 20), at(2026, 9, 9)]) {
      assert.deepEqual(keys(day), [], day.toDateString());
    }
  });

  test('окно предложения можно сделать другим', () => {
    assert.deepEqual(currentHolidays(holidays, at(2026, 12, 18), 1), []);
    assert.equal(currentHolidays(holidays, at(2026, 12, 19, 12), 1).length, 1);
  });
});

describe('holidays: ответы игрока', () => {
  const now = at(2026, 12, 15);

  test('без ответа — предлагаем; тема пока не включена', () => {
    const state = holidayState({ holidays, now, decisions: {} });
    assert.equal(state.offer.holiday.id, 'newyear');
    assert.equal(state.accepted, null);
  });

  test('«Да» — тема включена, плашки больше нет', () => {
    const state = holidayState({ holidays, now, decisions: { 'newyear:2026': 'yes' } });
    assert.equal(state.offer, null);
    assert.equal(state.accepted.holiday.theme, 'newyear');
  });

  test('«Нет, спасибо» — ни плашки, ни темы', () => {
    const state = holidayState({ holidays, now, decisions: { 'newyear:2026': 'no' } });
    assert.deepEqual(state, { offer: null, accepted: null });
  });

  test('ответ действует только на этот год: в следующем плашка вернётся', () => {
    const decisions = { 'newyear:2026': 'no' };
    assert.equal(holidayState({ holidays, now: at(2027, 12, 15), decisions }).offer.key, 'newyear:2027');
  });

  test('после праздника включённая тема выключается сама', () => {
    const decisions = { 'newyear:2026': 'yes' };
    assert.equal(holidayState({ holidays, now: at(2027, 1, 10, 23, 59), decisions }).accepted.key, 'newyear:2026');
    assert.equal(holidayState({ holidays, now: at(2027, 1, 11), decisions }).accepted, null);
  });

  test('«Да» включает тему и в неделю предложения, до начала праздника', () => {
    const state = holidayState({ holidays, now: at(2026, 12, 14), decisions: { 'newyear:2026': 'yes' } });
    assert.equal(state.accepted.phase, 'soon');
  });

  test('включённый праздник управляет темой через resolveTheme', () => {
    const state = holidayState({ holidays, now, decisions: { 'newyear:2026': 'yes' } });
    const theme = resolveTheme({ holiday: state.accepted.holiday.theme, stored: 'light', hostTheme: 'matrix' });
    assert.equal(theme, 'newyear');
    const after = holidayState({ holidays, now: at(2027, 2, 1), decisions: { 'newyear:2026': 'yes' } });
    assert.equal(resolveTheme({ holiday: after.accepted?.holiday.theme, stored: 'light' }), 'light',
      'после праздника возвращается выбор игрока');
  });
});

describe('holidays: хранение', () => {
  test('saveDecision и readDecisions возвращают сохранённое', () => {
    const storage = fakeStorage();
    saveDecision('newyear:2026', 'no', { storage, now: at(2026, 12, 15) });
    saveDecision('halloween:2026', 'yes', { storage, now: at(2026, 12, 15) });
    assert.deepEqual(readDecisions(storage), { 'newyear:2026': 'no', 'halloween:2026': 'yes' });
  });

  test('старые годы забываются, соседние остаются', () => {
    const storage = fakeStorage({
      [DECISIONS_KEY]: JSON.stringify({ 'newyear:2023': 'no', 'newyear:2025': 'yes' }),
    });
    const after = saveDecision('newyear:2026', 'yes', { storage, now: at(2026, 12, 15) });
    assert.deepEqual(after, { 'newyear:2025': 'yes', 'newyear:2026': 'yes' });
  });

  test('непонятный ответ и мусор в хранилище не ломают ничего', () => {
    const storage = fakeStorage({ [DECISIONS_KEY]: '{oops' });
    assert.deepEqual(readDecisions(storage), {});
    saveDecision('newyear:2026', 'maybe', { storage });
    assert.deepEqual(readDecisions(storage), {});
    assert.deepEqual(readDecisions(fakeStorage({ [DECISIONS_KEY]: '[1,2]' })), {});
    assert.deepEqual(
      readDecisions(fakeStorage({ [DECISIONS_KEY]: JSON.stringify({ a: 'yes', b: 'zzz', c: 5 }) })),
      { a: 'yes' },
    );
    assert.deepEqual(readDecisions(null), {});
  });

  test('хранилище недоступно — saveDecision не падает', () => {
    const broken = { getItem: () => null, setItem: () => { throw new Error('quota'); } };
    assert.doesNotThrow(() => saveDecision('newyear:2026', 'yes', { storage: broken }));
  });

  test('currentHolidayState: без файла праздников ничего не предлагает', () => {
    assert.deepEqual(currentHolidayState(null, { storage: fakeStorage() }), { offer: null, accepted: null });
    const state = currentHolidayState(data, { now: at(2026, 12, 15), storage: fakeStorage() });
    assert.equal(state.offer.holiday.id, 'newyear');
  });
});

describe('holidays: подмена даты для проверки', () => {
  const real = at(2026, 12, 11);
  test('?today= подменяет дату, мусор — нет', () => {
    assert.deepEqual(nowFromSearch('?today=2026-12-15', real), at(2026, 12, 15));
    assert.deepEqual(nowFromSearch('?x=1&today=2027-03-07', real), at(2027, 3, 7));
    for (const bad of ['', '?today=', '?today=2026-13-01', '?today=2026-02-30', '?today=tomorrow', '?today=26-1-1']) {
      assert.equal(nowFromSearch(bad, real), real, bad);
    }
  });

  test('подменённая дата открывает окно предложения', () => {
    const now = nowFromSearch('?today=2026-12-13', real);
    assert.equal(holidayState({ holidays, now }).offer?.key, 'newyear:2026');
    assert.equal(holidayState({ holidays, now: real }).offer, null, 'сегодня предложения ещё нет');
  });
});
