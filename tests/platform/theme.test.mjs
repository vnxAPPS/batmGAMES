import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, existsSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { join } from 'node:path';

import {
  THEMES, STORAGE_KEY, DEFAULT_THEME, isTheme, themeMeta, resolveTheme,
  hostTheme, hostOrder, orderGames, validateHosts,
} from '../../docs/_platform/theme.js';

const DOCS = fileURLToPath(new URL('../../docs/', import.meta.url));
const hosts = JSON.parse(readFileSync(join(DOCS, 'hosts.json'), 'utf8'));
const css = readFileSync(join(DOCS, '_platform', 'themes.css'), 'utf8');

describe('themes: набор', () => {
  test('шесть тем с ожидаемыми id', () => {
    assert.deepEqual(THEMES.map((t) => t.id), ['dark', 'light', 'newyear', 'halloween', 'spring', 'matrix']);
  });

  test('у каждой темы есть названия на двух языках, цвет шапки и образец', () => {
    for (const theme of THEMES) {
      assert.ok(theme.name.ru && theme.name.en, `${theme.id}: нет названия`);
      assert.match(theme.header, /^#[0-9a-f]{6}$/i, `${theme.id}: цвет шапки`);
      assert.equal(theme.swatch.length, 2, `${theme.id}: образец из двух цветов`);
      for (const color of theme.swatch) assert.match(color, /^#[0-9a-f]{6}$/i);
    }
  });

  test('каждой теме есть блок в themes.css', () => {
    for (const theme of THEMES) {
      assert.ok(css.includes(`[data-theme="${theme.id}"]`), `${theme.id}: нет блока CSS`);
    }
    // У матрицы моноширинный шрифт: это часть её стиля.
    const matrix = css.slice(css.indexOf('[data-theme="matrix"]'), css.indexOf('[data-theme="matrix"]') + 600);
    assert.match(matrix, /monospace/);
  });

  test('тёмная — тема по умолчанию', () => {
    assert.equal(DEFAULT_THEME, 'dark');
    assert.ok(isTheme('matrix') && !isTheme('purple') && !isTheme(null));
    assert.equal(themeMeta('nope').id, 'dark');
  });
});

describe('themes: какая тема активна', () => {
  test('параметр адреса важнее всего', () => {
    assert.equal(resolveTheme({ param: 'matrix', stored: 'light', hostTheme: 'newyear' }), 'matrix');
  });

  test('включённый праздник важнее выбора игрока и темы домена, но не адреса', () => {
    assert.equal(resolveTheme({ holiday: 'newyear', stored: 'light', hostTheme: 'matrix' }), 'newyear');
    assert.equal(resolveTheme({ param: 'dark', holiday: 'newyear', stored: 'light' }), 'dark');
    assert.equal(resolveTheme({ holiday: 'nope', stored: 'light' }), 'light', 'неизвестный праздник игнорируется');
  });

  test('выбор игрока важнее темы домена', () => {
    assert.equal(resolveTheme({ stored: 'light', hostTheme: 'matrix' }), 'light');
  });

  test('тема домена важнее схемы Telegram', () => {
    assert.equal(resolveTheme({ hostTheme: 'matrix', telegram: 'light' }), 'matrix');
  });

  test('без домена светлая схема Telegram даёт светлую тему', () => {
    assert.equal(resolveTheme({ telegram: 'light' }), 'light');
    assert.equal(resolveTheme({ telegram: 'dark' }), 'dark');
    assert.equal(resolveTheme({}), 'dark');
  });

  test('неизвестные значения игнорируются, а не ломают выбор', () => {
    assert.equal(resolveTheme({ param: 'neon', stored: 'glow', hostTheme: 'x', telegram: 'dark' }), 'dark');
    assert.equal(resolveTheme({ param: 'neon', stored: 'light' }), 'light');
  });
});

describe('hosts.json', () => {
  test('файл на месте и проходит проверку', () => {
    assert.ok(existsSync(join(DOCS, 'hosts.json')));
    assert.deepEqual(validateHosts(hosts), []);
  });

  test('games.helloneo.uk открывается в «матрице»', () => {
    assert.equal(hostTheme(hosts, 'games.helloneo.uk'), 'matrix');
  });

  test('чужая тема у неизвестного домена не подставляется', () => {
    assert.equal(hostTheme(hosts, 'example.com'), null);
    assert.deepEqual(hostOrder(hosts, 'example.com'), []);
  });

  test('ловит ошибки: версия, домен, тема, порядок', () => {
    const errors = validateHosts({
      version: 2,
      hosts: {
        'bad domain': { theme: 'dark' },
        'ok.test': { theme: 'neon' },
        'order.test': { order: 'memory' },
        'fine.test': { theme: 'light', order: ['memory'] },
      },
    }).join('\n');
    for (const expected of ['version must be 1', 'bad domain', 'unknown theme', 'order must be']) {
      assert.ok(errors.includes(expected), `нет: ${expected}\n${errors}`);
    }
  });
});

describe('orderGames: порядок домена', () => {
  const games = [{ slug: 'runner' }, { slug: 'snake' }, { slug: 'memory' }, { slug: 'orbital' }];

  test('перечисленные идут первыми, в своём порядке; остальные как были', () => {
    assert.deepEqual(
      orderGames(games, ['memory', 'orbital']).map((g) => g.slug),
      ['memory', 'orbital', 'runner', 'snake'],
    );
  });

  test('порядок можно перемешать частично', () => {
    assert.deepEqual(
      orderGames(games, ['snake']).map((g) => g.slug),
      ['snake', 'runner', 'memory', 'orbital'],
    );
  });

  test('неизвестные slug игнорируются, пустой порядок ничего не меняет', () => {
    assert.deepEqual(orderGames(games, ['nope']).map((g) => g.slug), games.map((g) => g.slug));
    assert.deepEqual(orderGames(games, []).map((g) => g.slug), games.map((g) => g.slug));
  });

  test('исходный список не меняется', () => {
    const copy = games.map((g) => g.slug);
    orderGames(games, ['memory']);
    assert.deepEqual(games.map((g) => g.slug), copy);
  });
});

describe('themes: сохранение выбора', () => {
  test('ключ выбора один и тот же для каталога и плеера', () => {
    assert.equal(STORAGE_KEY, 'batm:theme');
    // Обе страницы кладут ключ в localStorage — проверяем, что имя совпадает
    // с тем, что читает загрузчик темы до первой отрисовки.
    for (const page of ['index.html', 'play.html']) {
      const html = readFileSync(join(DOCS, page), 'utf8');
      assert.ok(html.includes(`localStorage.getItem('${STORAGE_KEY}')`), `${page}: нет раннего чтения темы`);
    }
  });
});
