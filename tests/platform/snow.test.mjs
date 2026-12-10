import { test } from 'node:test';
import assert from 'node:assert/strict';
import {
  FLAKE_KINDS, SNOW_ID, flakeCount, flakeDataUri, snowOptions, startSnow,
} from '../../docs/_platform/snow.js';
import { EFFECTS, bindThemeEffects } from '../../docs/_platform/theme-effects.js';

test('flakeDataUri: три вида кристаллов, каждый — валидный SVG', () => {
  assert.deepEqual(FLAKE_KINDS, ['rays', 'branches', 'ring']);
  const seen = new Set();
  for (const kind of FLAKE_KINDS) {
    const uri = flakeDataUri(kind);
    assert.match(uri, /^data:image\/svg\+xml;charset=utf-8,/);
    const svg = decodeURIComponent(uri.split(',')[1]);
    assert.match(svg, /^<svg [^>]*viewBox="0 0 32 32"/);
    assert.ok(svg.endsWith('</svg>'));
    seen.add(uri);
  }
  assert.equal(seen.size, 3, 'виды различаются');
  assert.throws(() => flakeDataUri('nope'), /unknown flake/);
});

test('flakeCount: густо на мониторе, бережно на телефоне, в пределах 36..120', () => {
  assert.equal(flakeCount(320, 400), 36);
  assert.equal(flakeCount(390, 844), 36);
  assert.equal(flakeCount(1920, 1080), 120);
  assert.equal(flakeCount(5000, 5000), 120);
  const mid = flakeCount(1280, 720);
  assert.ok(mid > 36 && mid < 120, `got ${mid}`);
});

test('snowOptions: падает вниз, качается, вращается, разлетается от курсора', () => {
  const o = snowOptions({ width: 1280, height: 720 });
  assert.equal(o.particles.move.direction, 'bottom');
  assert.equal(o.particles.move.enable, true);
  assert.equal(o.particles.wobble.enable, true);
  assert.ok(o.particles.wobble.distance > 0);
  assert.equal(o.particles.rotate.animation.enable, true);
  assert.equal(o.interactivity.events.onHover.mode, 'repulse');
  assert.equal(o.interactivity.detectsOn, 'window');
  assert.ok(o.interactivity.modes.repulse.distance >= 100);
  assert.equal(o.particles.number.value, flakeCount(1280, 720));
});

test('snowOptions: разные формы и размеры; холст под страницей', () => {
  const o = snowOptions();
  assert.ok(o.particles.shape.type.includes('image'));
  assert.ok(o.particles.shape.type.includes('circle'));
  assert.equal(o.particles.shape.options.image.length, FLAKE_KINDS.length);
  assert.ok(o.particles.size.value.max / o.particles.size.value.min >= 3, 'большой разброс размеров');
  assert.equal(o.fullScreen.zIndex, 0);
  assert.equal(o.pauseOnBlur, true);
  assert.equal(o.pauseOnOutsideViewport, true);
});

function fakeWin({ reduced = false } = {}) {
  return {
    innerWidth: 1024, innerHeight: 768,
    matchMedia: () => ({ matches: reduced }),
  };
}

function fakeEngine() {
  const calls = { load: [], destroyed: 0 };
  const engine = () => Promise.resolve({
    load: async (cfg) => { calls.load.push(cfg); return { destroy: () => { calls.destroyed += 1; } }; },
  });
  return { engine, calls };
}

test('startSnow: грузит движок и запускает контейнер с нашими настройками', async () => {
  const { engine, calls } = fakeEngine();
  const run = startSnow({ doc: {}, win: fakeWin(), engine });
  assert.equal(await run.started, true);
  assert.equal(calls.load.length, 1);
  assert.equal(calls.load[0].id, SNOW_ID);
  assert.equal(calls.load[0].options.particles.number.value, flakeCount(1024, 768));
  run.stop();
  assert.equal(calls.destroyed, 1);
  run.stop();
  assert.equal(calls.destroyed, 1, 'повторный stop безопасен');
});

test('startSnow: stop до окончания загрузки уничтожает контейнер сразу после создания', async () => {
  const { engine, calls } = fakeEngine();
  const run = startSnow({ doc: {}, win: fakeWin(), engine });
  run.stop();
  assert.equal(await run.started, false);
  assert.equal(calls.destroyed, 1);
});

test('startSnow: при prefers-reduced-motion не запускается', async () => {
  const { engine, calls } = fakeEngine();
  const run = startSnow({ doc: {}, win: fakeWin({ reduced: true }), engine });
  assert.equal(await run.started, false);
  assert.equal(calls.load.length, 0);
});

test('startSnow: сбой загрузки движка не роняет страницу', async () => {
  const log = console.info;
  console.info = () => {};
  try {
    const run = startSnow({ doc: {}, win: fakeWin(), engine: () => Promise.reject(new Error('boom')) });
    assert.equal(await run.started, false);
    run.stop();
  } finally {
    console.info = log;
  }
});

/** Минимальное окружение: документ с data-theme и наблюдатель, который зовём вручную. */
function fakeEnv() {
  const root = { dataset: {} };
  const observers = [];
  class FakeObserver {
    constructor(cb) { this.cb = cb; observers.push(this); }
    observe() {}
    disconnect() { this.dead = true; }
  }
  const win = { MutationObserver: FakeObserver };
  const setTheme = (theme) => {
    root.dataset.theme = theme;
    observers.filter((o) => !o.dead).forEach((o) => o.cb());
  };
  return { doc: { documentElement: root }, win, setTheme, root };
}

test('EFFECTS: у каждой темы с эффектом есть запись', () => {
  assert.deepEqual(Object.keys(EFFECTS).sort(), ['halloween', 'matrix', 'newyear', 'spring']);
});

test('bindThemeEffects: смена темы останавливает старый эффект и запускает новый', () => {
  const env = fakeEnv();
  const log = [];
  const mk = (name) => () => { log.push(`start:${name}`); return { stop: () => log.push(`stop:${name}`) }; };
  const unbind = bindThemeEffects({
    doc: env.doc, win: env.win, effects: { matrix: mk('rain'), newyear: mk('snow') },
  });

  env.setTheme('matrix');
  env.setTheme('matrix'); // та же тема — ничего
  env.setTheme('newyear');
  env.setTheme('dark'); // у темы нет эффекта
  env.setTheme('newyear');
  assert.deepEqual(log, [
    'start:rain', 'stop:rain', 'start:snow', 'stop:snow', 'start:snow',
  ]);

  unbind();
  assert.equal(log.at(-1), 'stop:snow', 'unbind останавливает текущий эффект');
});

test('bindThemeEffects: эффект запускается и для темы, выставленной до подключения', () => {
  const env = fakeEnv();
  env.root.dataset.theme = 'newyear';
  const log = [];
  bindThemeEffects({
    doc: env.doc, win: env.win,
    effects: { newyear: () => { log.push('start'); return { stop() {} }; } },
  });
  assert.deepEqual(log, ['start']);
});
