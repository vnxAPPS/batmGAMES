import { describe, test } from 'node:test';
import assert from 'node:assert/strict';
import { existsSync, readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { baseOptions, reducedMotion, startParticles } from '../../docs/_platform/particles.js';
import {
  HALLOWEEN_EMOJI, HALLOWEEN_ID, SPRING_EMOJI, SPRING_ID, emojiCount, halloweenOptions,
  springOptions, startHalloween, startSpring,
} from '../../docs/_platform/holiday-effects.js';
import {
  GARLAND_ATTRS, GARLAND_CLASSES, GARLAND_ID, createGarlandElement, startGarland,
} from '../../docs/_platform/garland.js';
import { EFFECTS, bindThemeEffects, combine } from '../../docs/_platform/theme-effects.js';
import { THEMES } from '../../docs/_platform/theme.js';

const PLATFORM = join(dirname(fileURLToPath(import.meta.url)), '..', '..', 'docs', '_platform');

const fakeWin = ({ reduced = false } = {}) => ({
  innerWidth: 1024, innerHeight: 768, matchMedia: () => ({ matches: reduced }),
});

function fakeEngine() {
  const calls = { load: [], destroyed: 0 };
  const engine = () => Promise.resolve({
    load: async (cfg) => { calls.load.push(cfg); return { destroy: () => { calls.destroyed += 1; } }; },
  });
  return { engine, calls };
}

describe('particles: общая основа', () => {
  test('baseOptions: холст под страницей, события с окна, разлёт от курсора', () => {
    const o = baseOptions();
    assert.equal(o.fullScreen.zIndex, 0);
    assert.equal(o.interactivity.detectsOn, 'window');
    assert.equal(o.interactivity.events.onHover.mode, 'repulse');
    assert.equal(o.pauseOnBlur, true);
    assert.equal(baseOptions({ repulse: { distance: 200 } }).interactivity.modes.repulse.distance, 200);
  });

  test('startParticles: запускает, останавливает и не падает на сбое', async () => {
    const { engine, calls } = fakeEngine();
    const run = startParticles({ doc: {}, win: fakeWin(), engine, id: 'x', options: { a: 1 } });
    assert.equal(await run.started, true);
    assert.deepEqual(calls.load, [{ id: 'x', options: { a: 1 } }]);
    run.stop();
    run.stop();
    assert.equal(calls.destroyed, 1);

    const log = console.info;
    console.info = () => {};
    try {
      const bad = startParticles({ doc: {}, win: fakeWin(), engine: () => Promise.reject(new Error('x')), id: 'y', options: {} });
      assert.equal(await bad.started, false);
    } finally { console.info = log; }
  });

  test('reduced-motion: ничего не запускается', async () => {
    assert.equal(reducedMotion(fakeWin({ reduced: true })), true);
    const { engine, calls } = fakeEngine();
    const run = startParticles({ doc: {}, win: fakeWin({ reduced: true }), engine, id: 'x', options: {} });
    assert.equal(await run.started, false);
    assert.equal(calls.load.length, 0);
  });
});

describe('holiday-effects: Хэллоуин и 8 Марта', () => {
  test('emojiCount в пределах и растёт с экраном', () => {
    assert.equal(emojiCount(320, 400), 18);
    assert.equal(emojiCount(5000, 5000), 56);
    assert.ok(emojiCount(1280, 720) > 18);
    assert.equal(emojiCount(1280, 720, { min: 20, max: 60 }) >= 20, true);
  });

  test('Хэллоуин: мыши, тыквы и привидения парят во все стороны', () => {
    const o = halloweenOptions({ width: 1280, height: 720 });
    assert.equal(o.particles.shape.type, 'emoji');
    assert.ok(HALLOWEEN_EMOJI.includes('🦇') && HALLOWEEN_EMOJI.includes('🎃') && HALLOWEEN_EMOJI.includes('👻'));
    assert.deepEqual(o.particles.shape.options.emoji.value, HALLOWEEN_EMOJI);
    assert.equal(o.particles.move.direction, 'none');
    assert.equal(o.particles.move.random, true);
    assert.equal(o.particles.wobble.enable, true);
    assert.equal(o.interactivity.events.onHover.mode, 'repulse');
    assert.equal(o.particles.number.value, emojiCount(1280, 720));
  });

  test('8 Марта: цветы падают вниз, покачиваясь', () => {
    const o = springOptions({ width: 1280, height: 720 });
    assert.deepEqual(o.particles.shape.options.emoji.value, SPRING_EMOJI);
    assert.equal(o.particles.move.direction, 'bottom');
    assert.equal(o.particles.move.random, false);
    assert.equal(o.particles.rotate.animation.enable, true);
    assert.equal(o.interactivity.detectsOn, 'window');
  });

  test('запуск использует свои id и настройки', async () => {
    for (const [start, id] of [[startHalloween, HALLOWEEN_ID], [startSpring, SPRING_ID]]) {
      const { engine, calls } = fakeEngine();
      const run = start({ doc: {}, win: fakeWin(), engine });
      assert.equal(await run.started, true);
      assert.equal(calls.load[0].id, id);
      run.stop();
      assert.equal(calls.destroyed, 1);
    }
    assert.notEqual(HALLOWEEN_ID, SPRING_ID);
  });
});

describe('garland: гирлянда на готовой библиотеке', () => {
  function fakeDoc() {
    const body = { children: [], prepend(el) { this.children.unshift(el); } };
    const make = () => {
      const attrs = {};
      return {
        attrs, id: '', className: '', removed: false,
        setAttribute(k, v) { attrs[k] = v; },
        remove() { this.removed = true; body.children = body.children.filter((c) => c !== this); },
      };
    };
    return { body, createElement: make };
  }

  test('элемент: классы и атрибуты библиотеки, скрыт от скринридеров', () => {
    const el = createGarlandElement(fakeDoc());
    assert.equal(el.id, GARLAND_ID);
    assert.equal(el.className, GARLAND_CLASSES);
    assert.match(GARLAND_CLASSES, /\bchristmas-lights\b/);
    assert.match(GARLAND_CLASSES, /\bcl-garland\b/);
    assert.equal(el.attrs['aria-hidden'], 'true');
    for (const [k, v] of Object.entries(GARLAND_ATTRS)) assert.equal(el.attrs[k], v);
    assert.equal(GARLAND_ATTRS['data-z-index'], '1', 'под страницей');
  });

  test('startGarland: добавляет элемент, init и убирает при stop', async () => {
    const doc = fakeDoc();
    const calls = [];
    const lib = { init: (el) => calls.push(['init', el.id]), destroy: (el) => calls.push(['destroy', el.id]) };
    const run = startGarland({ doc, win: {}, loader: async () => lib });
    assert.equal(await run.started, true);
    assert.equal(doc.body.children.length, 1);
    run.stop();
    assert.equal(doc.body.children.length, 0);
    assert.deepEqual(calls, [['init', GARLAND_ID], ['destroy', GARLAND_ID]]);
    run.stop(); // повторный stop безопасен
  });

  test('stop до окончания загрузки — элемент не появляется', async () => {
    const doc = fakeDoc();
    const run = startGarland({ doc, win: {}, loader: async () => ({ init() {}, destroy() {} }) });
    run.stop();
    assert.equal(await run.started, false);
    assert.equal(doc.body.children.length, 0);
  });

  test('сбой загрузки библиотеки не роняет страницу', async () => {
    const log = console.info;
    console.info = () => {};
    try {
      const run = startGarland({ doc: fakeDoc(), win: {}, loader: () => Promise.reject(new Error('no')) });
      assert.equal(await run.started, false);
    } finally { console.info = log; }
  });

  test('библиотека и лицензия лежат у нас, без CDN', () => {
    const lib = join(PLATFORM, 'vendor', 'christmas-lights.js');
    assert.ok(existsSync(lib));
    assert.ok(existsSync(join(PLATFORM, 'vendor', 'LICENSE-christmas-lights.txt')));
    const src = readFileSync(lib, 'utf8');
    assert.match(src, /MIT License/);
    assert.doesNotMatch(src, /\bfetch\(|XMLHttpRequest|jsdelivr/, 'библиотека не ходит в сеть');
    assert.match(readFileSync(join(PLATFORM, 'vendor', 'README.txt'), 'utf8'), /christmas-lights/);
  });
});

describe('theme-effects: эффекты тем', () => {
  test('каждая праздничная тема имеет эффект', () => {
    assert.deepEqual(Object.keys(EFFECTS).sort(), ['halloween', 'matrix', 'newyear', 'spring']);
    const ids = new Set(THEMES.map((t) => t.id));
    for (const theme of Object.keys(EFFECTS)) assert.ok(ids.has(theme), `${theme}: нет такой темы`);
  });

  test('combine запускает все эффекты и останавливает все', () => {
    const log = [];
    const mk = (n) => () => { log.push(`start:${n}`); return { stop: () => log.push(`stop:${n}`) }; };
    const run = combine(mk('a'), mk('b'))({});
    run.stop();
    assert.deepEqual(log, ['start:a', 'start:b', 'stop:a', 'stop:b']);
  });

  test('смена темы переключает эффекты', () => {
    const root = { dataset: {} };
    const observers = [];
    class Obs { constructor(cb) { this.cb = cb; observers.push(this); } observe() {} disconnect() { this.dead = true; } }
    const log = [];
    const mk = (n) => () => { log.push(`start:${n}`); return { stop: () => log.push(`stop:${n}`) }; };
    const unbind = bindThemeEffects({
      doc: { documentElement: root }, win: { MutationObserver: Obs },
      effects: { halloween: mk('bats'), spring: mk('petals') },
    });
    for (const theme of ['halloween', 'spring', 'dark', 'spring']) {
      root.dataset.theme = theme;
      observers.filter((o) => !o.dead).forEach((o) => o.cb());
    }
    assert.deepEqual(log, ['start:bats', 'stop:bats', 'start:petals', 'stop:petals', 'start:petals']);
    unbind();
  });
});
