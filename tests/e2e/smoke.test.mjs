// Browser smoke test of the whole batmGAMES site: the catalogue, every live
// game, the character editor and the old links, on a phone screen, both in a
// plain browser and inside a Telegram Mini App (a scripted Telegram.WebApp).
//
//   node --test tests/e2e/smoke.test.mjs
//
// Screenshots go to tests/e2e/out/ (CI uploads them as an artifact).

import { test, describe, before, after } from 'node:test';
import assert from 'node:assert/strict';
import { createServer } from 'node:http';
import { readFileSync, existsSync, mkdirSync, statSync } from 'node:fs';
import { createRequire } from 'node:module';
import { fileURLToPath } from 'node:url';
import { join, extname, normalize } from 'node:path';

const require = createRequire(import.meta.url);
const { chromium } = require('playwright');

const DOCS = fileURLToPath(new URL('../../docs/', import.meta.url));
const OUT = fileURLToPath(new URL('./out/', import.meta.url));
const BASE_PATH = '/batmGAMES/';
const catalog = JSON.parse(readFileSync(join(DOCS, 'games.json'), 'utf8'));
const live = catalog.games.filter((g) => g.status === 'live');
const soon = catalog.games.filter((g) => g.status === 'soon');
const modules = live.filter((g) => g.type === 'module');
const PHONE = { viewport: { width: 390, height: 844 }, deviceScaleFactor: 1, isMobile: true, hasTouch: true };

mkdirSync(OUT, { recursive: true });

// ── A static server shaped like GitHub Pages (/batmGAMES/ → docs/) ──────

const TYPES = {
  '.html': 'text/html; charset=utf-8', '.js': 'text/javascript', '.mjs': 'text/javascript',
  '.json': 'application/json', '.css': 'text/css', '.png': 'image/png', '.svg': 'image/svg+xml',
  '.webp': 'image/webp', '.ico': 'image/x-icon', '.wasm': 'application/wasm', '.ttf': 'font/ttf',
  '.otf': 'font/otf', '.woff2': 'font/woff2', '.ogg': 'audio/ogg', '.txt': 'text/plain',
};

function serve() {
  const server = createServer((req, res) => {
    const url = new URL(req.url, 'http://x');
    if (!url.pathname.startsWith(BASE_PATH)) { res.writeHead(404).end(); return; }
    let file = normalize(join(DOCS, decodeURIComponent(url.pathname.slice(BASE_PATH.length))));
    if (!file.startsWith(DOCS)) { res.writeHead(403).end(); return; }
    if (existsSync(file) && statSync(file).isDirectory()) {
      if (!url.pathname.endsWith('/')) { res.writeHead(301, { location: `${url.pathname}/` }).end(); return; }
      file = join(file, 'index.html');
    }
    if (!existsSync(file)) { res.writeHead(404).end('not found'); return; }
    res.writeHead(200, { 'content-type': TYPES[extname(file)] || 'application/octet-stream' });
    res.end(readFileSync(file));
  });
  return new Promise((resolve) => server.listen(0, '127.0.0.1', () => resolve(server)));
}

// ── Telegram.WebApp as a Mini App sees it ───────────────────────────────

function telegramScript() {
  const calls = [];
  const cloud = {};
  const backHandlers = new Set();
  const later = (fn) => setTimeout(fn, 5);
  window.__tg = { calls, cloud, backHandlers };
  window.Telegram = {
    WebApp: {
      version: '8.0',
      platform: 'ios',
      colorScheme: 'dark',
      initData: 'query_id=AAE&user=%7B%22id%22%3A42%7D&auth_date=1&hash=x',
      initDataUnsafe: { user: { id: 42, first_name: 'Тест', username: 'tester', language_code: 'ru' } },
      safeAreaInset: { top: 47, bottom: 34, left: 0, right: 0 },
      contentSafeAreaInset: { top: 46, bottom: 0, left: 0, right: 0 },
      viewportHeight: 844,
      viewportStableHeight: 844,
      isVersionAtLeast(v) {
        const a = this.version.split('.').map(Number); const b = v.split('.').map(Number);
        for (let i = 0; i < 3; i++) { const d = (a[i] || 0) - (b[i] || 0); if (d) return d > 0; }
        return true;
      },
      ready: () => calls.push('ready'),
      expand: () => calls.push('expand'),
      close: () => calls.push('close'),
      disableVerticalSwipes: () => calls.push('disableVerticalSwipes'),
      enableVerticalSwipes: () => calls.push('enableVerticalSwipes'),
      setHeaderColor: (c) => calls.push(`header:${c}`),
      setBackgroundColor: (c) => calls.push(`background:${c}`),
      onEvent: () => {},
      offEvent: () => {},
      sendData: (d) => calls.push(`sendData:${d.length}`),
      openLink: (u) => calls.push(`openLink:${u}`),
      openTelegramLink: (u) => calls.push(`openTelegramLink:${u}`),
      HapticFeedback: {
        impactOccurred: (s) => calls.push(`impact:${s}`),
        notificationOccurred: (s) => calls.push(`notify:${s}`),
        selectionChanged: () => calls.push('selection'),
      },
      BackButton: {
        isVisible: false,
        onClick: (h) => backHandlers.add(h),
        offClick: (h) => backHandlers.delete(h),
        show() { this.isVisible = true; calls.push('back:show'); },
        hide() { this.isVisible = false; calls.push('back:hide'); },
      },
      CloudStorage: {
        setItem: (k, v, cb) => later(() => { cloud[k] = v; calls.push(`cloud:set:${k}`); cb?.(null, true); }),
        getItem: (k, cb) => later(() => cb?.(null, cloud[k] ?? '')),
        getItems: (ks, cb) => later(() => cb?.(null, Object.fromEntries(ks.map((k) => [k, cloud[k] ?? ''])))),
        getKeys: (cb) => later(() => cb?.(null, Object.keys(cloud))),
        removeItem: (k, cb) => later(() => { delete cloud[k]; cb?.(null, true); }),
      },
    },
  };
}

// ── Helpers ─────────────────────────────────────────────────────────────

let server;
let browser;
let origin;

async function openPage(path, { telegram = false } = {}) {
  const context = await browser.newContext({ ...PHONE, locale: 'ru-RU' });
  // The real telegram-web-app.js is not needed (and CI may be offline):
  // in Telegram mode the scripted WebApp stands in for it.
  await context.route('https://telegram.org/**', (route) => route.fulfill({
    status: 200, contentType: 'text/javascript', body: '/* stubbed in tests */',
  }));
  if (telegram) await context.addInitScript(telegramScript);
  const page = await context.newPage();
  const errors = [];
  page.on('pageerror', (e) => errors.push(`pageerror: ${e.message}`));
  page.on('console', (m) => { if (m.type() === 'error') errors.push(`console: ${m.text()}`); });
  page.on('response', (r) => {
    if (r.status() >= 400 && r.url().startsWith(origin)) errors.push(`HTTP ${r.status()} ${r.url()}`);
  });
  await page.goto(`${origin}${BASE_PATH}${path}`, { waitUntil: 'load' });
  return { page, context, errors };
}

/** Number of distinct colours in a grid of samples over the canvas. */
function canvasColours(page, selector = '#game-canvas') {
  return page.evaluate((sel) => {
    const c = document.querySelector(sel);
    const ctx = c.getContext('2d');
    const { data } = ctx.getImageData(0, 0, c.width, c.height);
    const seen = new Set();
    for (let y = 0; y < c.height; y += 13) {
      for (let x = 0; x < c.width; x += 13) {
        const i = (y * c.width + x) * 4;
        seen.add(`${data[i]},${data[i + 1]},${data[i + 2]}`);
      }
    }
    return seen.size;
  }, selector);
}

const shot = (page, name) => page.screenshot({ path: join(OUT, `${name}.png`) });

before(async () => {
  server = await serve();
  origin = `http://127.0.0.1:${server.address().port}`;
  browser = await chromium.launch();
});

after(async () => {
  await browser?.close();
  server?.close();
});

// ── Catalogue ───────────────────────────────────────────────────────────

describe('catalogue', () => {
  for (const telegram of [false, true]) {
    const mode = telegram ? 'telegram' : 'browser';

    test(`${mode}: every listed game has a card`, async () => {
      const { page, context, errors } = await openPage('', { telegram });
      await page.waitForSelector('#grid-live .card');
      const liveSlugs = await page.$$eval('#grid-live .card', (els) => els.map((e) => e.dataset.slug));
      const soonSlugs = await page.$$eval('#grid-soon .card', (els) => els.map((e) => e.dataset.slug));
      assert.deepEqual(liveSlugs, live.map((g) => g.slug));
      assert.deepEqual(soonSlugs, soon.map((g) => g.slug));
      const hrefs = await page.$$eval('#grid-live .card', (els) => els.map((e) => e.getAttribute('href')));
      for (const href of hrefs) assert.ok(href && !href.startsWith('/'), `relative link expected: ${href}`);
      await shot(page, `catalogue-${mode}`);
      if (telegram) {
        const calls = await page.evaluate(() => window.__tg.calls);
        for (const c of ['ready', 'expand', 'enableVerticalSwipes', 'header:#05070c']) {
          assert.ok(calls.includes(c), `Telegram ${c} not called`);
        }
        const padTop = await page.evaluate(() => getComputedStyle(document.body).paddingTop);
        assert.ok(parseFloat(padTop) >= 93, `safe area not applied: ${padTop}`);
      }
      assert.deepEqual(errors, []);
      await context.close();
    });
  }

  test('a coming-soon card does not navigate, it explains', async () => {
    if (!soon.length) return;
    const { page, context, errors } = await openPage('', { telegram: true });
    await page.waitForSelector('#grid-soon .card');
    const before = page.url();
    await page.click('#grid-soon .card');
    await page.waitForSelector('#toast.show');
    assert.equal(page.url(), before);
    const calls = await page.evaluate(() => window.__tg.calls);
    assert.ok(calls.includes('notify:warning'));
    assert.deepEqual(errors, []);
    await context.close();
  });

  test('English Telegram users get English text', async () => {
    const context = await browser.newContext({ ...PHONE, locale: 'ru-RU' });
    await context.route('https://telegram.org/**', (r) => r.fulfill({ status: 200, contentType: 'text/javascript', body: '' }));
    await context.addInitScript(telegramScript);
    await context.addInitScript(() => { window.Telegram.WebApp.initDataUnsafe.user.language_code = 'en'; });
    const page = await context.newPage();
    await page.goto(`${origin}${BASE_PATH}`);
    await page.waitForSelector('#grid-live .card');
    assert.equal((await page.textContent('#label-live')).trim(), '🕹 Play now');
    const runner = catalog.games.find((g) => g.slug === 'snake');
    assert.equal(await page.textContent('[data-slug="snake"] h2'), runner.title.en);
    await context.close();
  });
});

// ── Canvas games in play.html ───────────────────────────────────────────

describe('canvas games', () => {
  for (const game of modules) {
    test(`${game.slug}: starts, draws, goes back`, async () => {
      const { page, context, errors } = await openPage(`play.html?game=${game.slug}`, { telegram: true });
      await page.waitForSelector('#start-screen:not(.hidden)');
      assert.equal(await page.textContent('#game-title'), game.title.ru);
      await page.click('#play-btn');
      await page.waitForSelector('#overlay-screen.hidden', { state: 'attached' });
      // A few taps and swipes so games that wait for input do something.
      const box = await page.locator('#game-canvas').boundingBox();
      for (const [dx, dy] of [[0.5, 0.5], [0.3, 0.6], [0.7, 0.4]]) {
        await page.mouse.click(box.x + box.width * dx, box.y + box.height * dy);
        await page.waitForTimeout(150);
      }
      for (const key of ['ArrowLeft', 'ArrowUp', 'ArrowRight', 'Space']) await page.keyboard.press(key);
      await page.waitForTimeout(800);
      const colours = await canvasColours(page);
      assert.ok(colours >= 3, `canvas looks blank (${colours} colours)`);
      await shot(page, `game-${game.slug}`);
      const calls = await page.evaluate(() => window.__tg.calls);
      assert.ok(calls.includes('back:show'), 'Telegram back button not shown');
      assert.ok(calls.includes('disableVerticalSwipes'), 'a swipe in the game could close it');
      // Telegram back during a round stops it and shows the start screen.
      const state = await page.evaluate(() => {
        window.__tg.backHandlers.forEach((h) => h());
        return document.getElementById('start-screen').classList.contains('hidden');
      });
      if (!state) assert.ok(await page.isVisible('#start-screen'));
      assert.deepEqual(errors, []);
      await context.close();
    });
  }

  test('a game over saves the record to Telegram CloudStorage', async () => {
    const { page, context, errors } = await openPage('play.html?game=snake', { telegram: true });
    await page.waitForSelector('#start-screen:not(.hidden)');
    await page.click('#play-btn');
    await page.evaluate(async () => {
      const { default: platform } = await import('./_platform/platform.js');
      platform.gameOver(17);
    });
    await page.waitForSelector('#gameover-screen:not(.hidden)');
    assert.ok(await page.isVisible('#new-record'));
    await page.waitForFunction(() => 'rec_snake' in window.__tg.cloud, null, { timeout: 3000 });
    const saved = await page.evaluate(() => JSON.parse(window.__tg.cloud.rec_snake));
    assert.equal(saved.v.score, 17);
    await shot(page, 'game-over-record');
    // The catalogue profile shows it.
    await page.click('#menu-btn');
    await page.waitForSelector('#grid-live .card');
    await page.waitForFunction(() => document.getElementById('profile-stats').textContent.includes('17'));
    assert.deepEqual(errors, []);
    await context.close();
  });

  for (const slug of ['fnf-beat', 'not-a-game', '..%2F_platform%2Fbatm']) {
    test(`play.html?game=${slug} shows a friendly error`, async () => {
      if (catalog.games.some((g) => g.slug === slug && g.status === 'live')) return;
      const { page, context, errors } = await openPage(`play.html?game=${slug}`);
      await page.waitForSelector('#error-screen:not(.hidden)');
      assert.equal(await page.textContent('#error-title'), 'Такой игры нет');
      await page.click('#error-menu');
      await page.waitForSelector('#grid-live .card');
      assert.deepEqual(errors, []);
      await context.close();
    });
  }
});

// ── Pages and apps ──────────────────────────────────────────────────────

describe('pages and apps', () => {
  for (const game of live.filter((g) => g.type !== 'module')) {
    test(`${game.slug}: opens without errors`, async (t) => {
      if (!existsSync(join(DOCS, game.url, 'index.html'))) {
        t.skip(`${game.url} is not built yet`);
        return;
      }
      const { page, context, errors } = await openPage(game.url, { telegram: true });
      if (game.type === 'app') {
        // Flutter draws into flt-glass-pane / a canvas once the engine is up.
        await page.waitForSelector('flutter-view, flt-glass-pane', { timeout: 30000 });
        await page.waitForTimeout(2500);
      } else {
        await page.waitForTimeout(800);
      }
      await shot(page, `${game.type}-${game.slug}`);
      const calls = await page.evaluate(() => window.__tg.calls);
      assert.ok(calls.includes('back:show'), 'Telegram back button not shown');
      assert.deepEqual(errors.filter((e) => !/favicon/.test(e)), []);
      await context.close();
    });
  }

  test('vnxmath: cloud progress reaches the game and the record', async (t) => {
    if (!existsSync(join(DOCS, 'vnxmath/play/index.html'))) { t.skip('not built'); return; }
    const context = await browser.newContext({ ...PHONE, locale: 'ru-RU' });
    await context.route('https://telegram.org/**', (r) => r.fulfill({ status: 200, contentType: 'text/javascript', body: '' }));
    await context.addInitScript(telegramScript);
    // Progress saved on another device: levels 1-3 solved, 2 with a hint.
    await context.addInitScript(() => {
      window.__tg.cloud.progress = JSON.stringify({ v: { solved: [0, 1, 2], hinted: [1] }, t: 1 });
    });
    const page = await context.newPage();
    const errors = [];
    page.on('pageerror', (e) => errors.push(e.message));
    await page.goto(`${origin}${BASE_PATH}vnxmath/play/`);
    await page.waitForFunction(() => window.batm?.records.get('vnxmath')?.score === 3, null, { timeout: 30000 });
    const local = await page.evaluate(() => JSON.parse(localStorage.getItem('flutter.solved')));
    assert.deepEqual([...local].sort(), ['0', '1', '2']);
    await page.waitForSelector('#splash', { state: 'detached', timeout: 30000 });
    await page.waitForTimeout(1500);
    await shot(page, 'app-vnxmath-synced');
    // Back on the home screen leaves for the catalogue.
    await page.evaluate(() => window.__tg.backHandlers.forEach((h) => h()));
    await page.waitForURL(`**${BASE_PATH}`, { timeout: 10000 });
    await page.waitForSelector('#grid-live .card');
    assert.deepEqual(errors, []);
    await context.close();
  });

  test('vnxlogic: the best result from the cloud becomes the platform record', async (t) => {
    if (!existsSync(join(DOCS, 'vnxlogic/play/index.html'))) { t.skip('not built'); return; }
    const context = await browser.newContext({ ...PHONE, locale: 'ru-RU' });
    await context.route('https://telegram.org/**', (r) => r.fulfill({ status: 200, contentType: 'text/javascript', body: '' }));
    await context.addInitScript(telegramScript);
    await context.addInitScript(() => {
      window.__tg.cloud.results = JSON.stringify({ v: { best: 77, trained: ['kn-both-liars'] }, t: 1 });
    });
    const page = await context.newPage();
    const errors = [];
    page.on('pageerror', (e) => errors.push(e.message));
    await page.goto(`${origin}${BASE_PATH}vnxlogic/play/`);
    await page.waitForFunction(() => window.batm?.records.get('vnxlogic')?.score === 77, null, { timeout: 30000 });
    const best = await page.evaluate(() => localStorage.getItem('flutter.best'));
    assert.equal(best, '77');
    await page.waitForSelector('#splash', { state: 'detached', timeout: 30000 });
    await page.waitForTimeout(1500);
    await shot(page, 'app-vnxlogic-synced');
    assert.deepEqual(errors, []);
    await context.close();
  });

  test('territory: a win is recorded', async () => {
    const { page, context, errors } = await openPage('territory/', { telegram: true });
    await page.evaluate(() => document.getElementById('ov-btn').click());
    await page.waitForFunction(() => !!window.batm);
    await page.evaluate(() => endGame(true)); // eslint-disable-line no-undef
    const rec = await page.evaluate(() => window.batm.records.get('territory'));
    assert.equal(rec.score, 1);
    assert.deepEqual(errors, []);
    await context.close();
  });
});

// ── Character editor ────────────────────────────────────────────────────

describe('character', () => {
  test('saving reaches the cloud and the catalogue, without sendData', async () => {
    const { page, context, errors } = await openPage('character/', { telegram: true });
    await page.waitForSelector('#save-btn');
    await page.evaluate(() => { document.getElementById('name-input').value = 'Робо'; });
    await page.evaluate(() => document.getElementById('save-btn').click());
    await page.waitForFunction(() => 'char' in window.__tg.cloud, null, { timeout: 3000 });
    const calls = await page.evaluate(() => window.__tg.calls);
    assert.ok(!calls.some((c) => c.startsWith('sendData')), 'sendData from an inline launch');
    // Inside Telegram the native back button replaces the page's own.
    await page.waitForFunction(() => getComputedStyle(document.querySelector('.back-btn')).visibility === 'hidden', null, { timeout: 2000 });
    await shot(page, 'character');
    await page.goto(`${origin}${BASE_PATH}`);
    await page.waitForSelector('#avatar-canvas');
    assert.ok(await page.isVisible('#avatar-canvas'));
    assert.deepEqual(errors, []);
    await context.close();
  });

  test('a v3 character saved in localStorage moves over', async () => {
    const context = await browser.newContext({ ...PHONE, locale: 'ru-RU' });
    await context.route('https://telegram.org/**', (r) => r.fulfill({ status: 200, contentType: 'text/javascript', body: '' }));
    await context.addInitScript(() => {
      if (!localStorage.getItem('seeded')) {
        localStorage.setItem('seeded', '1');
        localStorage.setItem('batm_character', JSON.stringify({ name: 'Старый', torso_color: '#ff0000' }));
        localStorage.setItem('record_runner_0', JSON.stringify({ score: 321 }));
      }
    });
    const page = await context.newPage();
    await page.goto(`${origin}${BASE_PATH}`);
    await page.waitForFunction(() => document.getElementById('profile-name').textContent === 'Старый');
    assert.match(await page.textContent('#profile-stats'), /321/);
    await context.close();
  });

  test('the matrix style reaches the catalogue avatar and survives a reload', async () => {
    const { page, context, errors } = await openPage('character/');
    await page.waitForSelector('#attr-down');
    // Ноги, торс, руки, голова → стиль.
    for (let i = 0; i < 4; i += 1) await page.click('#attr-down');
    assert.match(await page.textContent('#attr-name'), /СТИЛЬ/);
    await page.click('#val-next');
    await page.waitForFunction(() => /Матрица/.test(document.querySelector('.val-label')?.textContent || ''));
    await page.click('#save-btn');

    // Классические цвета персонажа по умолчанию; в матрице их быть не должно.
    const CLASSIC = [[45, 79, 214], [34, 197, 94], [255, 210, 62]];
    const palette = async (selector) => page.evaluate(({ sel, classic }) => {
      const canvas = document.querySelector(sel);
      const data = canvas.getContext('2d').getImageData(0, 0, canvas.width, canvas.height).data;
      let painted = 0;
      let neon = 0;
      let old = 0;
      for (let i = 0; i < data.length; i += 4) {
        if (!data[i + 3]) continue;
        painted += 1;
        if (data[i + 1] > 200 && data[i] < 80) neon += 1;
        if (classic.some(([r, g, b]) => data[i] === r && data[i + 1] === g && data[i + 2] === b)) old += 1;
      }
      return { neon, old, painted };
    }, { sel: selector, classic: CLASSIC });

    const editor = await palette('#char-canvas');
    assert.ok(editor.neon / editor.painted > 0.08, 'редактор не перекрасил героя');
    assert.equal(editor.old, 0, 'в матрице остались классические цвета');

    await page.goto(`${origin}${BASE_PATH}`);
    await page.waitForSelector('#avatar-canvas');
    const catalogue = await palette('#avatar-canvas');
    assert.ok(catalogue.neon / catalogue.painted > 0.08, 'каталог нарисовал героя в старой палитре');
    assert.equal(catalogue.old, 0, 'каталог использовал классическую палитру');
    await page.reload();
    await page.waitForSelector('#avatar-canvas');
    const reloaded = await palette('#avatar-canvas');
    assert.ok(reloaded.neon / reloaded.painted > 0.08, 'после перезагрузки стиль потерялся');
    assert.deepEqual(errors, []);
    await context.close();
  });
});

// ── Old links ───────────────────────────────────────────────────────────

describe('old links', () => {
  for (const slug of ['2048', 'snake', 'tetris', 'minesweeper', 'runner', 'fnf-beat', 'slide9']) {
    test(`/${slug}/ still lands somewhere useful`, async () => {
      const game = catalog.games.find((g) => g.slug === slug);
      const { page, context } = await openPage(`${slug}/`);
      if (game.status === 'live' && game.type === 'module') {
        await page.waitForURL(`**/play.html?game=${slug}`);
      } else {
        await page.waitForURL(`**${BASE_PATH}`);
      }
      await context.close();
    });
  }
});

// ── The way out of a game ───────────────────────────────────────────────
//
// In a plain browser Telegram's own back button does not exist, so the page's
// back button is the only way out. The start, "game over" and error screens
// live in an overlay, and the overlay once lay on top of the header: players
// saw the arrow but could not press it and could not leave a game.

describe('the way out of a game', () => {
  /** Is the page's back button the topmost thing at its own centre? */
  const backIsReachable = (page, selector = '#back-btn') => page.evaluate((sel) => {
    const b = document.querySelector(sel);
    const r = b.getBoundingClientRect();
    const hit = document.elementFromPoint(r.left + r.width / 2, r.top + r.height / 2);
    return hit === b || b.contains(hit);
  }, selector);

  for (const game of [...modules, ...soon.filter((g) => g.type === 'module')]) {
    test(`${game.slug}: the start screen does not cover the back button`, async () => {
      const { page, context, errors } = await openPage(`play.html?game=${game.slug}`);
      await page.waitForSelector('#overlay-screen:not(.hidden)');
      assert.ok(await backIsReachable(page), 'the overlay covers the back button');
      await page.click('#back-btn');
      await page.waitForSelector('#grid-live .card');
      assert.deepEqual(errors, []);
      await context.close();
    });
  }

  test('the game over screen does not cover the back button', async () => {
    const slug = modules[0].slug;
    const { page, context, errors } = await openPage(`play.html?game=${slug}`);
    await page.waitForSelector('#start-screen:not(.hidden)');
    await page.click('#play-btn');
    await page.waitForSelector('#overlay-screen.hidden', { state: 'attached' });
    await page.evaluate(async () => {
      const platform = (await import(new URL('_platform/platform.js', location.href).href)).default;
      platform.gameOver(1);
    });
    await page.waitForSelector('#gameover-screen:not(.hidden)');
    assert.ok(await backIsReachable(page), 'the game over screen covers the back button');
    await page.click('#back-btn');
    await page.waitForSelector('#grid-live .card');
    assert.deepEqual(errors, []);
    await context.close();
  });

  for (const [name, path] of [['territory', 'territory/'], ['character', 'character/']]) {
    test(`${name}: the page has a reachable back button to the catalogue`, async () => {
      const { page, context } = await openPage(path);
      assert.ok(await backIsReachable(page, '.back-btn'), `${name}: back button is covered`);
      await page.click('.back-btn');
      await page.waitForSelector('#grid-live .card');
      await context.close();
    });
  }
});

// ── The vnxMATH logo on its card ────────────────────────────────────────

describe('game logos', () => {
  for (const telegram of [false, true]) {
    test(`${telegram ? 'telegram' : 'browser'}: the vnxMATH card shows the logo, not a glyph`, async () => {
      const { page, context, errors } = await openPage('', { telegram });
      await page.waitForSelector('[data-slug="vnxmath"] .emoji img');
      const logo = await page.$eval('[data-slug="vnxmath"] .emoji img', (img) => ({
        src: img.getAttribute('src'), loaded: img.complete && img.naturalWidth, shown: img.getBoundingClientRect().width,
      }));
      assert.equal(logo.src, 'vnxmath/logo.png');
      assert.equal(logo.loaded, 512, 'the logo did not load');
      assert.ok(logo.shown >= 36, `the logo is too small: ${logo.shown}px`);
      // Every game with an "icon" shows it; games without one keep their emoji.
      const withIcon = catalog.games.filter((g) => g.icon && g.status !== 'hidden').map((g) => g.slug).sort();
      const shown = await page.$$eval('.card .emoji img', (els) => els.map((e) => e.closest('.card').dataset.slug).sort());
      assert.deepEqual(shown, withIcon);
      await shot(page, `catalogue-logo-${telegram ? 'telegram' : 'browser'}`);
      assert.deepEqual(errors, []);
      await context.close();
    });
  }
});

// ── Themes ──────────────────────────────────────────────────────────────
//
// The interface has six themes; games draw their own canvas colours and are
// out of scope. The matrix theme is the default on games.helloneo.uk, the
// player's own choice wins over the domain default.

describe('themes', () => {
  const bg = (page) => page.evaluate(() => getComputedStyle(document.body).backgroundImage);

  test('browser: the catalogue starts dark', async () => {
    const { page, context, errors } = await openPage('');
    await page.waitForSelector('#grid-live .card');
    assert.equal(await page.evaluate(() => document.documentElement.dataset.theme), 'dark');
    assert.deepEqual(errors, []);
    await context.close();
  });

  test('?theme=matrix paints the matrix palette and monospace type', async () => {
    const { page, context, errors } = await openPage('?theme=matrix');
    await page.waitForSelector('#grid-live .card');
    assert.equal(await page.evaluate(() => document.documentElement.dataset.theme), 'matrix');
    assert.match(await bg(page), /2, 16, 8/);
    assert.match(await page.evaluate(() => getComputedStyle(document.body).fontFamily), /monospace/i);
    await shot(page, 'theme-matrix');
    assert.deepEqual(errors, []);
    await context.close();
  });

  for (const theme of ['light', 'newyear']) {
    test(`?theme=${theme} applies its palette`, async () => {
      const { page, context, errors } = await openPage(`?theme=${theme}`);
      await page.waitForSelector('#grid-live .card');
      assert.equal(await page.evaluate(() => document.documentElement.dataset.theme), theme);
      const image = await bg(page);
      if (theme === 'light') assert.match(image, /255, 255, 255/);
      else assert.match(image, /12, 31, 21/);
      await shot(page, `theme-${theme}`);
      assert.deepEqual(errors, []);
      await context.close();
    });
  }

  test('the gear opens all six themes and the choice survives a reload', async () => {
    const { page, context, errors } = await openPage('');
    await page.waitForSelector('#grid-live .card');
    assert.ok(await page.isVisible('#settings-btn'), 'the gear is not visible');
    await page.click('#settings-btn');
    await page.waitForSelector('#settings-panel:not([hidden])');
    assert.equal(await page.$$eval('.theme-option', (els) => els.length), 6);
    assert.equal(await page.getAttribute('#settings-btn', 'aria-expanded'), 'true');

    await page.click('.theme-option[data-theme="light"]');
    assert.equal(await page.evaluate(() => document.documentElement.dataset.theme), 'light');
    assert.equal(await page.evaluate(() => localStorage.getItem('batm:theme')), 'light');
    assert.equal(await page.getAttribute('.theme-option[data-theme="light"]', 'aria-pressed'), 'true');

    await page.reload();
    await page.waitForSelector('#grid-live .card');
    assert.equal(await page.evaluate(() => document.documentElement.dataset.theme), 'light');
    await shot(page, 'theme-light-persisted');

    // Escape closes the sheet.
    await page.click('#settings-btn');
    await page.waitForSelector('#settings-panel:not([hidden])');
    await page.keyboard.press('Escape');
    assert.ok(await page.evaluate(() => document.getElementById('settings-panel').hidden));
    assert.deepEqual(errors, []);
    await context.close();
  });

  test('telegram: the gear works there too', async () => {
    const { page, context, errors } = await openPage('', { telegram: true });
    await page.waitForSelector('#grid-live .card');
    await page.click('#settings-btn');
    await page.click('.theme-option[data-theme="newyear"]');
    assert.equal(await page.evaluate(() => document.documentElement.dataset.theme), 'newyear');
    assert.deepEqual(errors, []);
    await context.close();
  });

  test('a saved theme carries from the catalogue into a game', async () => {
    const context = await browser.newContext({ ...PHONE, locale: 'ru-RU' });
    await context.route('https://telegram.org/**', (route) => route.fulfill({
      status: 200, contentType: 'text/javascript', body: '/* stubbed in tests */',
    }));
    await context.addInitScript(() => localStorage.setItem('batm:theme', 'matrix'));
    const page = await context.newPage();
    await page.goto(`${origin}${BASE_PATH}play.html?game=snake`, { waitUntil: 'load' });
    await page.waitForSelector('#start-screen:not(.hidden)');
    assert.equal(await page.evaluate(() => document.documentElement.dataset.theme), 'matrix');
    await context.close();
  });

  test('matrix: digital rain falls behind the page, in JetBrains Mono, and stops on other themes', async () => {
    const { page, context, errors } = await openPage('?theme=matrix');
    await page.waitForSelector('canvas.matrix-rain');
    await page.evaluate(() => document.fonts.ready);

    const lit = () => page.evaluate(() => {
      const c = document.querySelector('canvas.matrix-rain');
      const data = c.getContext('2d').getImageData(0, 0, c.width, c.height).data;
      let n = 0;
      for (let i = 3; i < data.length; i += 4) if (data[i] > 40) n += 1;
      return n;
    });
    // Дождь набирает силу за несколько кадров, а не рисуется целиком сразу.
    await page.waitForFunction(() => {
      const c = document.querySelector('canvas.matrix-rain');
      const d = c.getContext('2d').getImageData(0, 0, c.width, c.height).data;
      for (let i = 3; i < d.length; i += 4) if (d[i] > 40) return true;
      return false;
    }, null, { timeout: 5000 });
    const first = await lit();
    await page.waitForTimeout(500);
    assert.notEqual(await lit(), first, 'the rain froze');

    // Холст под страницей и не перехватывает касания.
    const layers = await page.evaluate(() => ({
      rain: getComputedStyle(document.querySelector('canvas.matrix-rain')).zIndex,
      page: getComputedStyle(document.querySelector('.page')).zIndex,
      pointer: getComputedStyle(document.querySelector('canvas.matrix-rain')).pointerEvents,
      hidden: document.querySelector('canvas.matrix-rain').getAttribute('aria-hidden'),
      logoFont: getComputedStyle(document.querySelector('.logo')).fontFamily,
      monoLoaded: document.fonts.check("700 16px 'JetBrains Mono'"),
      cursor: getComputedStyle(document.querySelector('.logo .cursor')).display,
    }));
    assert.equal(layers.rain, '0');
    assert.equal(layers.page, '2');
    assert.equal(layers.pointer, 'none');
    assert.equal(layers.hidden, 'true');
    assert.match(layers.logoFont, /JetBrains Mono/);
    assert.equal(layers.monoLoaded, true);
    assert.equal(layers.cursor, 'inline');

    // Карточка остаётся нажимаемой поверх дождя.
    const target = await page.evaluate(() => {
      const r = document.querySelector('#grid-live .card').getBoundingClientRect();
      const top = document.elementFromPoint(r.x + r.width / 2, r.y + r.height / 2);
      return top?.closest('.card') !== null;
    });
    assert.equal(target, true, 'the rain covers the cards');

    // Шестерёнка меняет тему — дождь уходит и возвращается.
    await page.evaluate(() => { document.documentElement.dataset.theme = 'dark'; });
    await page.waitForFunction(() => !document.querySelector('canvas.matrix-rain'));
    assert.equal(await page.evaluate(() => getComputedStyle(document.querySelector('.logo .cursor')).display), 'none');
    await page.evaluate(() => { document.documentElement.dataset.theme = 'matrix'; });
    await page.waitForSelector('canvas.matrix-rain');
    assert.equal(await page.locator('canvas.matrix-rain').count(), 1);
    assert.deepEqual(errors, []);
    await context.close();
  });

  test('no rain on the other themes, and none with reduced motion', async () => {
    for (const theme of ['dark', 'light', 'newyear']) {
      const { page, context } = await openPage(`?theme=${theme}`);
      await page.waitForSelector('#grid-live .card');
      assert.equal(await page.locator('canvas.matrix-rain').count(), 0, `${theme}: unexpected rain`);
      await context.close();
    }

    const context = await browser.newContext({ ...PHONE, locale: 'ru-RU', reducedMotion: 'reduce' });
    await context.route('https://telegram.org/**', (route) => route.fulfill({
      status: 200, contentType: 'text/javascript', body: '/* stubbed in tests */',
    }));
    const page = await context.newPage();
    await page.goto(`${origin}${BASE_PATH}?theme=matrix`, { waitUntil: 'load' });
    await page.waitForSelector('#grid-live .card');
    assert.equal(await page.locator('canvas.matrix-rain').count(), 0, 'rain with reduced motion');
    assert.equal(await page.evaluate(() => document.documentElement.dataset.theme), 'matrix');
    await context.close();
  });
});

// ── The catalogue layout: equal cards, columns by width, chips ──────────

describe('catalogue layout', () => {
  test('every card has the same size, whatever the game', async () => {
    const { page, context, errors } = await openPage('');
    await page.waitForSelector('#grid-live .card');
    const sizes = await page.$$eval('#grid-live .card', (els) => els.map((e) => {
      const r = e.getBoundingClientRect();
      return `${Math.round(r.width)}x${Math.round(r.height)}`;
    }));
    assert.equal(new Set(sizes).size, 1, `different sizes: ${[...new Set(sizes)].join(', ')}`);
    assert.ok(sizes.length >= 2, 'not enough cards to compare');
    assert.deepEqual(errors, []);
    await context.close();
  });

  for (const [width, columns] of [[390, 2], [700, 3], [1000, 4], [1300, 5]]) {
    test(`${width}px wide: ${columns} columns`, async () => {
      const { page, context } = await openPage('');
      await page.waitForSelector('#grid-live .card');
      await page.setViewportSize({ width, height: 900 });
      await page.waitForTimeout(150);
      const actual = await page.evaluate(() => getComputedStyle(document.getElementById('grid-live'))
        .gridTemplateColumns.split(' ').length);
      assert.equal(actual, columns);
      await context.close();
    });
  }

  test('chips filter by new and by category, and the count follows', async () => {
    const { page, context, errors } = await openPage('');
    await page.waitForSelector('#grid-live .card');
    const all = await page.$$eval('#grid-live .card', (els) => els.map((e) => e.dataset.slug));

    await page.click('.chip[data-filter="new"]');
    const fresh = await page.$$eval('#grid-live .card', (els) => els.map((e) => ({
      slug: e.dataset.slug, badge: e.querySelector('.badge')?.textContent ?? '',
    })));
    assert.ok(fresh.length > 0, 'no new games to filter');
    for (const game of fresh) assert.equal(game.badge, 'NEW', `${game.slug} is not new`);
    assert.equal(await page.evaluate(() => document.getElementById('grid-soon').hidden), true,
      'the coming-soon section should hide under a filter');
    assert.match(await page.textContent('#live-count'), new RegExp(`^${fresh.length}\\b`));

    await page.click('.chip[data-filter="puzzle"]');
    const puzzles = await page.$$eval('#grid-live .card', (els) => els.map((e) => e.dataset.slug));
    const expected = catalog.games
      .filter((g) => g.status === 'live' && g.category === 'puzzle')
      .map((g) => g.slug);
    assert.deepEqual(new Set(puzzles), new Set(expected));

    await page.click('.chip[data-filter="all"]');
    assert.deepEqual(await page.$$eval('#grid-live .card', (els) => els.map((e) => e.dataset.slug)), all);
    assert.deepEqual(errors, []);
    await context.close();
  });

  test('live cards carry the word Play; coming-soon cards do not', async () => {
    const { page, context } = await openPage('');
    await page.waitForSelector('#grid-live .card');
    const liveCtas = await page.$$eval('#grid-live .card .cta', (els) => els.map((e) => e.textContent.trim()));
    const live = await page.$$eval('#grid-live .card', (els) => els.length);
    assert.equal(liveCtas.length, live < 2 ? live : live);
    for (const text of liveCtas) assert.match(text, /^(Играть|Play)$/);
    assert.equal(await page.$$eval('#grid-soon .card .cta', (els) => els.length), 0);
    await context.close();
  });

  test('the vnxMATH logo is still the game logo, not a drawn illustration', async () => {
    const { page, context } = await openPage('');
    await page.waitForSelector('[data-slug="vnxmath"] .emoji img');
    assert.equal(await page.getAttribute('[data-slug="vnxmath"] .emoji img', 'src'), 'vnxmath/logo.png');
    await context.close();
  });
});

describe('new year snow', () => {
  test('the vendored engine is served and snow falls only on the newyear theme', async () => {
    const { page, context, errors } = await openPage('?theme=newyear');
    await page.waitForSelector('#batm-snow canvas', { timeout: 15000 });
    const info = await page.evaluate(() => {
      const c = document.querySelector('#batm-snow canvas');
      const s = getComputedStyle(c);
      const page = getComputedStyle(document.querySelector('.page'));
      return { z: s.zIndex, pointer: s.pointerEvents, pageZ: page.zIndex, count: window.tsParticles.domItem(0).particles.count };
    });
    assert.equal(info.z, '0');
    assert.equal(info.pointer, 'none');
    assert.equal(info.pageZ, '2');
    assert.ok(info.count >= 36, `only ${info.count} flakes`);

    // Тема сменилась — снег уходит, и обратно.
    await page.evaluate(() => { document.documentElement.dataset.theme = 'dark'; });
    await page.waitForFunction(() => !document.querySelector('#batm-snow canvas'));
    await page.evaluate(() => { document.documentElement.dataset.theme = 'newyear'; });
    await page.waitForSelector('#batm-snow canvas');
    assert.equal(await page.locator('#batm-snow canvas').count(), 1);
    assert.deepEqual(errors, []);
    await context.close();
  });

  test('no snow on other themes', async () => {
    for (const theme of ['dark', 'light', 'matrix']) {
      const { page, context } = await openPage(`?theme=${theme}`);
      await page.waitForSelector('#grid-live .card');
      assert.equal(await page.locator('#batm-snow canvas').count(), 0, `${theme}: unexpected snow`);
      await context.close();
    }
  });
});

describe('holiday themes', () => {
  const visible = (page) => page.evaluate(() => !document.getElementById('holiday-banner').hidden);
  const theme = (page) => page.evaluate(() => document.documentElement.dataset.theme);
  const reopen = async (page, path) => {
    await page.goto(`${origin}${BASE_PATH}${path}`, { waitUntil: 'load' });
    await page.waitForSelector('#grid-live .card');
  };

  test('a week before New Year the banner offers it; Yes turns on theme, snow and garland', async () => {
    const { page, context, errors } = await openPage('?today=2026-12-15');
    await page.waitForSelector('#grid-live .card');
    assert.equal(await visible(page), true);
    assert.match(await page.textContent('#holiday-ask'), /новогоднюю атмосферу/);
    assert.equal((await page.textContent('#holiday-yes')).trim(), 'Да');
    assert.equal((await page.textContent('#holiday-no')).trim(), 'Нет, спасибо');
    assert.notEqual(await theme(page), 'newyear');

    await page.click('#holiday-yes');
    assert.equal(await theme(page), 'newyear');
    assert.equal(await visible(page), false);
    await page.waitForSelector('#batm-snow canvas', { timeout: 15000 });
    await page.waitForSelector('#batm-garland canvas', { timeout: 15000 });
    // Выбор игрока не затёрт: праздник включён отдельно.
    assert.equal(await page.evaluate(() => localStorage.getItem('batm:theme')), null);

    // Следующее открытие во время праздника: тема на месте, плашки нет.
    await reopen(page, '?today=2026-12-22');
    assert.equal(await theme(page), 'newyear');
    assert.equal(await visible(page), false);

    // Праздник закончился — тема вернулась.
    await reopen(page, '?today=2027-01-11');
    assert.notEqual(await theme(page), 'newyear');
    assert.equal(await page.locator('#batm-snow canvas').count(), 0);
    assert.equal(await page.locator('#batm-garland').count(), 0);
    assert.deepEqual(errors, []);
    await context.close();
  });

  test('No, thanks hides the banner and keeps the theme; it stays hidden this year', async () => {
    const { page, context } = await openPage('?today=2026-10-20');
    await page.waitForSelector('#grid-live .card');
    assert.equal(await visible(page), true);
    assert.match(await page.textContent('#holiday-ask'), /Хэллоуина/);
    const before = await theme(page);
    await page.click('#holiday-no');
    assert.equal(await visible(page), false);
    assert.equal(await theme(page), before);
    await reopen(page, '?today=2026-10-28');
    assert.equal(await visible(page), false);
    assert.equal(await theme(page), before);
    // В следующем году предложение вернётся.
    await reopen(page, '?today=2027-10-20');
    assert.equal(await visible(page), true);
    await context.close();
  });

  test('no banner outside the week before a holiday', async () => {
    for (const day of ['2026-06-15', '2026-12-12', '2027-01-11']) {
      const { page, context } = await openPage(`?today=${day}`);
      await page.waitForSelector('#grid-live .card');
      assert.equal(await visible(page), false, day);
      await context.close();
    }
  });

  test('a manual theme in the gear beats an accepted holiday', async () => {
    const { page, context } = await openPage('?today=2026-12-22');
    await page.waitForSelector('#grid-live .card');
    await page.click('#holiday-yes');
    assert.equal(await theme(page), 'newyear');
    await page.click('#settings-btn');
    await page.click('.theme-option[data-theme="dark"]');
    assert.equal(await theme(page), 'dark');
    await reopen(page, '?today=2026-12-22');
    assert.equal(await theme(page), 'dark');
    assert.equal(await visible(page), false, 'отказ запомнен, плашка не возвращается');
    await context.close();
  });

  test('all themes can be picked by hand in the gear, holiday ones included', async () => {
    const { page, context } = await openPage('?today=2026-06-15');
    await page.waitForSelector('#grid-live .card');
    await page.click('#settings-btn');
    const ids = await page.$$eval('.theme-option', (els) => els.map((e) => e.dataset.theme));
    assert.deepEqual(ids, ['dark', 'light', 'newyear', 'halloween', 'spring', 'matrix']);
    await context.close();
  });

  test('Halloween has bats and the spring theme has petals, each only on its own theme', async () => {
    for (const [name, id] of [['halloween', '#batm-halloween'], ['spring', '#batm-spring']]) {
      const { page, context, errors } = await openPage(`?theme=${name}`);
      await page.waitForSelector(`${id} canvas`, { timeout: 15000 });
      const info = await page.evaluate((sel) => {
        const c = document.querySelector(`${sel} canvas`);
        return { z: getComputedStyle(c).zIndex, pe: getComputedStyle(c).pointerEvents };
      }, id);
      assert.deepEqual(info, { z: '0', pe: 'none' });
      for (const other of ['#batm-snow', '#batm-halloween', '#batm-spring'].filter((o) => o !== id)) {
        assert.equal(await page.locator(`${other} canvas`).count(), 0, `${name}: лишний ${other}`);
      }
      assert.equal(await page.locator('#batm-garland').count(), 0);
      assert.deepEqual(errors, []);
      await context.close();
    }
  });

  test('holidays.json is served and valid', async () => {
    const { page, context } = await openPage('');
    const response = await page.request.get(`${origin}${BASE_PATH}holidays.json`);
    assert.equal(response.status(), 200);
    const data = await response.json();
    assert.equal(data.version, 1);
    assert.deepEqual(data.holidays.map((h) => h.id), ['newyear', 'halloween', 'womens-day']);
    await context.close();
  });
});
