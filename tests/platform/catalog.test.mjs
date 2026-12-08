import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, existsSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { join } from 'node:path';

import {
  validateCatalog, hrefFor, sections, playableModule,
} from '../../docs/_platform/catalog.js';

const DOCS = fileURLToPath(new URL('../../docs/', import.meta.url));
const catalog = JSON.parse(readFileSync(join(DOCS, 'games.json'), 'utf8'));

describe('docs/games.json', () => {
  test('is valid', () => {
    assert.deepEqual(validateCatalog(catalog), []);
  });

  for (const game of catalog.games.filter((g) => g.status === 'live')) {
    test(`${game.slug}: its files are in place`, async () => {
      if (game.type === 'module') {
        const file = join(DOCS, '_games', `${game.slug}.js`);
        assert.ok(existsSync(file), `${file} is missing`);
        const source = readFileSync(file, 'utf8');
        assert.match(source, new RegExp(`slug:\\s*['"]${game.slug}['"]`), 'meta.slug differs');
        assert.doesNotMatch(source, /Coming Soon/i, 'a live game is still a stub');
      } else {
        const index = join(DOCS, game.url, 'index.html');
        assert.ok(existsSync(index), `${index} is missing`);
      }
    });
  }

  test('every module file is listed, so nothing is orphaned', () => {
    const listed = new Set(catalog.games.filter((g) => g.type === 'module').map((g) => g.slug));
    for (const slug of ['2048', 'fnf-beat', 'memory', 'minesweeper', 'orbital', 'runner', 'slide9', 'snake', 'tetris']) {
      assert.ok(listed.has(slug), `${slug}.js is not in games.json`);
    }
  });
});

describe('validateCatalog', () => {
  const ok = {
    slug: 'demo', type: 'module', status: 'live', category: 'arcade',
    title: { ru: 'Демо', en: 'Demo' }, description: { ru: 'д', en: 'd' },
    emoji: '🎮', color: '#112233',
  };

  test('accepts a minimal game', () => {
    assert.deepEqual(validateCatalog({ version: 1, games: [ok] }), []);
  });

  test('catches the usual mistakes', () => {
    const errors = validateCatalog({
      version: 2,
      games: [
        { ...ok, slug: 'Bad Slug' },
        { ...ok, slug: 'demo' },
        { ...ok, slug: 'demo' },
        { ...ok, slug: 'app1', type: 'app' },
        { ...ok, slug: 'mod1', url: 'x/' },
        { ...ok, slug: 'col', color: 'red' },
        { ...ok, slug: 'txt', title: { ru: 'Только ру' } },
        { ...ok, slug: 'cat', category: 'casino' },
        { ...ok, slug: 'st', status: 'beta' },
      ],
    });
    const text = errors.join('\n');
    for (const expected of [
      'version must be 1', 'bad slug', 'duplicate slug', 'app needs a url',
      'a module has no url', 'color must be', 'title needs ru and en',
      'unknown category', 'status must be',
    ]) {
      assert.ok(text.includes(expected), `missing: ${expected}\n${text}`);
    }
  });

  test('rejects non-objects', () => {
    assert.deepEqual(validateCatalog(null), ['catalogue is not an object']);
    assert.ok(validateCatalog({ version: 1, games: 'x' }).includes('games must be a list'));
  });
});

describe('links and sections', () => {
  test('modules run in play.html, pages and apps open their folder', () => {
    assert.equal(hrefFor({ type: 'module', slug: 'snake' }), 'play.html?game=snake');
    assert.equal(hrefFor({ type: 'app', slug: 'vnxmath', url: 'vnxmath/play/' }), 'vnxmath/play/');
  });

  test('hidden games stay out, live and soon are split', () => {
    const { live, soon } = sections(catalog);
    assert.ok(live.every((g) => g.status === 'live'));
    assert.ok(soon.every((g) => g.status === 'soon'));
    assert.ok(![...live, ...soon].some((g) => g.status === 'hidden'));
  });

  test('play.html only runs live modules', () => {
    assert.ok(playableModule(catalog, 'snake'));
    assert.equal(playableModule(catalog, 'vnxmath'), null, 'an app is not a module');
    assert.equal(playableModule(catalog, 'fnf-beat'), null, 'soon is not playable');
    assert.equal(playableModule(catalog, 'slide9'), null, 'hidden is not playable');
    assert.equal(playableModule(catalog, '../evil'), null);
  });
});

describe('game logos (the optional "icon" of a card)', () => {
  const ok = {
    slug: 'demo', type: 'module', status: 'live', category: 'arcade',
    title: { ru: 'Демо', en: 'Demo' }, description: { ru: 'д', en: 'd' },
    emoji: '🎮', color: '#112233',
  };
  const check = (icon) => validateCatalog({ version: 1, games: [{ ...ok, icon }] });

  test('a relative image path is accepted', () => {
    for (const icon of ['logo.png', 'vnxmath/logo.png', 'a/b/c.webp', 'x/mark.svg']) {
      assert.deepEqual(check(icon), [], icon);
    }
  });

  test('anything that is not a relative image path is rejected', () => {
    for (const icon of ['/logo.png', 'https://x.test/logo.png', '../logo.png', 'a/../b.png', 'logo.gif', 'logo', '', 42]) {
      assert.ok(check(icon).some((e) => e.includes('icon must be')), `accepted: ${icon}`);
    }
  });

  for (const game of catalog.games.filter((g) => g.icon)) {
    test(`${game.slug}: the logo file exists`, () => {
      assert.ok(existsSync(join(DOCS, game.icon)), `${game.icon} is missing`);
    });
  }

  test('the vnxLOGIC logo on the card is the very file of the Play Store icon', () => {
    const card = readFileSync(join(DOCS, 'vnxlogic/logo.png'));
    const store = readFileSync(fileURLToPath(new URL('../../mobile/vnxlogic/store/icon-512.png', import.meta.url)));
    assert.ok(card.equals(store), 'docs/vnxlogic/logo.png differs from mobile/vnxlogic/store/icon-512.png');
  });

  test('the vnxMATH logo on the card is the very file of the Play Store icon', () => {
    // One logo for vnxMATH everywhere. If the app icon is ever redrawn, the
    // card has to follow, and this test is the reminder.
    const card = readFileSync(join(DOCS, catalog.games.find((g) => g.slug === 'vnxmath').icon));
    const store = readFileSync(join(DOCS, '../mobile/vnxmath/store/icon-512.png'));
    assert.ok(card.equals(store), 'docs/vnxmath/logo.png differs from mobile/vnxmath/store/icon-512.png');
  });
});
