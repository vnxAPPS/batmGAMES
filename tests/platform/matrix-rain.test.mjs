import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import { existsSync, readFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { join } from 'node:path';

import {
  GLYPHS, RAIN_COLORS, rainSettings, randomGlyph, createColumns, stepColumns,
  startRain, bindRainToTheme,
} from '../../docs/_platform/matrix-rain.js';

const DOCS = fileURLToPath(new URL('../../docs/', import.meta.url));

/** Детерминированный «random»: по кругу отдаёт заданные значения. */
function sequence(...values) {
  let i = 0;
  return () => values[i++ % values.length];
}

describe('matrix-rain: символы и настройки', () => {
  test('набор — катакана и цифры, как на сайте vnxMATRIX', () => {
    assert.match(GLYPHS, /^[ァ-ヶ0-9]+$/u);
    assert.ok(GLYPHS.includes('0') && GLYPHS.includes('ア'));
  });

  test('randomGlyph не выходит за набор на краях диапазона', () => {
    assert.equal(randomGlyph(() => 0), GLYPHS[0]);
    assert.equal(randomGlyph(() => 0.999999), GLYPHS.at(-1));
  });

  test('цвета — классический зелёный и светлая голова', () => {
    assert.match(RAIN_COLORS.trail, /^#[0-9a-f]{6}$/i);
    assert.match(RAIN_COLORS.head, /^#[0-9a-f]{6}$/i);
  });

  test('настройки разумны для любого экрана', () => {
    for (const [w, h] of [[320, 568], [390, 844], [1280, 800], [2560, 1440]]) {
      const s = rainSettings(w, h);
      assert.ok(s.fontSize >= 10 && s.fontSize <= 32, `fontSize ${s.fontSize}`);
      assert.ok(s.fps >= 10 && s.fps <= 60, `fps ${s.fps}`);
      assert.ok(s.opacity > 0 && s.opacity <= 1, `opacity ${s.opacity}`);
    }
  });
});

describe('matrix-rain: колонки', () => {
  test('колонок столько, сколько символов помещается в ширину', () => {
    assert.equal(createColumns({ width: 160, height: 100, fontSize: 16 }).columns, 10);
    assert.equal(createColumns({ width: 161, height: 100, fontSize: 16 }).columns, 11);
    assert.equal(createColumns({ width: 0, height: 100, fontSize: 16 }).columns, 1);
  });

  test('капли стартуют выше экрана, скорость в пределах 0.55–0.85 строки за кадр', () => {
    const s = createColumns({ width: 800, height: 600, fontSize: 16 });
    assert.equal(s.drops.length, s.columns);
    assert.ok(s.drops.every((d) => d <= 0), 'капля стартует в кадре');
    assert.ok(s.speeds.every((v) => v >= 0.55 && v < 0.85 + 1e-9));
    assert.ok(s.glyphs.every((g) => GLYPHS.includes(g)));
  });

  test('шаг рисует только капли, уже вошедшие в кадр, и двигает их', () => {
    const state = createColumns({ width: 32, height: 160, fontSize: 16, random: () => 0 });
    // random=0: drops=-0, значит y=0 — ещё не в кадре.
    assert.deepEqual(stepColumns(state, () => 0), []);
    assert.ok(state.drops.every((d) => d === state.speeds[0]));

    state.drops = [2, -5];
    const heads = stepColumns(state, () => 0.5);
    assert.equal(heads.length, 1);
    assert.deepEqual({ x: heads[0].x, y: heads[0].y }, { x: 0, y: 32 });
    assert.ok(GLYPHS.includes(heads[0].glyph));
    assert.ok(state.drops[0] > 2 && state.drops[1] > -5);
  });

  test('символ меняется только при редком броске', () => {
    const state = createColumns({ width: 16, height: 160, fontSize: 16, random: () => 0.5 });
    state.drops = [3];
    const before = state.glyphs[0];
    stepColumns(state, () => 0.5); // 0.5 <= 0.88 — без замены
    assert.equal(state.glyphs[0], before);
    stepColumns(state, sequence(0.95, 0.1)); // > 0.88 — новый символ
    assert.equal(state.glyphs[0], randomGlyph(() => 0.1));
  });

  test('упавшая за экран капля возвращается наверх только при редком броске', () => {
    const state = createColumns({ width: 16, height: 160, fontSize: 16, random: () => 0.5 });
    state.drops = [20]; // y=320 > height
    stepColumns(state, () => 0.5);
    assert.ok(state.drops[0] > 20, 'без броска капля продолжает падать');

    state.drops = [20];
    stepColumns(state, sequence(0.5, 0.99, 0.5));
    assert.equal(state.drops[0], 0, 'при броске капля вернулась в начало');
  });
});

// ── Подставной DOM ───────────────────────────────────────────────

function fakeCanvas() {
  const calls = [];
  const ctx = new Proxy({ calls }, {
    get: (t, k) => (k in t ? t[k] : (...args) => { calls.push([k, ...args]); }),
    set: (t, k, v) => { t[k] = v; return true; },
  });
  return {
    attrs: {}, style: {}, className: '', removed: false, calls,
    setAttribute(k, v) { this.attrs[k] = v; },
    getContext() { return ctx; },
    remove() { this.removed = true; },
  };
}

function fakeEnv({ reduced = false, theme = 'dark' } = {}) {
  const canvases = [];
  const docListeners = {};
  const winListeners = {};
  let observerCallback = null;
  const doc = {
    hidden: false,
    body: { prepend: (c) => canvases.push(c) },
    documentElement: { dataset: { theme } },
    createElement: () => fakeCanvas(),
    addEventListener: (type, fn) => { docListeners[type] = fn; },
    removeEventListener: (type) => { delete docListeners[type]; },
  };
  let frames = 0;
  const win = {
    innerWidth: 390, innerHeight: 844, devicePixelRatio: 3,
    matchMedia: () => ({ matches: reduced }),
    requestAnimationFrame: () => { frames += 1; return frames; },
    cancelAnimationFrame: () => {},
    setTimeout: () => 1, clearTimeout: () => {},
    addEventListener: (type, fn) => { winListeners[type] = fn; },
    removeEventListener: (type) => { delete winListeners[type]; },
    MutationObserver: class {
      constructor(cb) { observerCallback = cb; }
      observe() {}
      disconnect() { observerCallback = null; }
    },
  };
  return {
    doc, win, canvases, docListeners, winListeners,
    setTheme(id) { doc.documentElement.dataset.theme = id; observerCallback?.(); },
    frames: () => frames,
  };
}

describe('matrix-rain: холст', () => {
  test('startRain создаёт скрытый от читалок холст и ограничивает DPR двойкой', () => {
    const env = fakeEnv();
    const rain = startRain(env);
    assert.equal(env.canvases.length, 1);
    const canvas = env.canvases[0];
    assert.equal(canvas.className, 'matrix-rain');
    assert.equal(canvas.attrs['aria-hidden'], 'true');
    assert.equal(canvas.width, 390 * 2, 'DPR 3 ограничен до 2');
    assert.equal(canvas.height, 844 * 2);
    assert.equal(canvas.style.opacity, String(rainSettings(390, 844).opacity));
    assert.match(canvas.style.maskImage, /linear-gradient/);
    assert.ok(env.frames() >= 1, 'анимация запущена');
    rain.stop();
  });

  test('stop убирает холст и снимает обработчики', () => {
    const env = fakeEnv();
    const rain = startRain(env);
    assert.ok(env.winListeners.resize && env.docListeners.visibilitychange);
    rain.stop();
    assert.equal(env.canvases[0].removed, true);
    assert.equal(env.winListeners.resize, undefined);
    assert.equal(env.docListeners.visibilitychange, undefined);
  });

  test('prefers-reduced-motion: ничего не создаётся и не анимируется', () => {
    const env = fakeEnv({ reduced: true });
    const rain = startRain(env);
    assert.equal(env.canvases.length, 0);
    assert.equal(env.frames(), 0);
    assert.equal(rain.canvas, null);
    assert.doesNotThrow(() => rain.stop());
  });

  test('в фоновой вкладке анимация останавливается, при возврате продолжается', () => {
    const env = fakeEnv();
    startRain(env);
    const started = env.frames();
    env.doc.hidden = true;
    env.docListeners.visibilitychange();
    env.doc.hidden = false;
    env.docListeners.visibilitychange();
    assert.ok(env.frames() > started, 'после возврата кадры снова запрошены');
  });
});

describe('matrix-rain: привязка к теме', () => {
  test('на матрице дождь идёт сразу, на других темах не начинается', () => {
    const matrix = fakeEnv({ theme: 'matrix' });
    bindRainToTheme(matrix);
    assert.equal(matrix.canvases.length, 1);

    const dark = fakeEnv({ theme: 'dark' });
    bindRainToTheme(dark);
    assert.equal(dark.canvases.length, 0);
  });

  test('смена темы включает и выключает дождь, повторы не плодят холсты', () => {
    const env = fakeEnv({ theme: 'dark' });
    bindRainToTheme(env);
    env.setTheme('matrix');
    env.setTheme('matrix');
    assert.equal(env.canvases.length, 1, 'один холст на одну включённую тему');
    assert.equal(env.canvases[0].removed, false);

    env.setTheme('light');
    assert.equal(env.canvases[0].removed, true, 'дождь снят вместе с темой');

    env.setTheme('matrix');
    assert.equal(env.canvases.length, 2);
    assert.equal(env.canvases[1].removed, false);
  });

  test('функция отписки останавливает дождь и наблюдателя', () => {
    const env = fakeEnv({ theme: 'matrix' });
    const unbind = bindRainToTheme(env);
    unbind();
    assert.equal(env.canvases[0].removed, true);
    env.setTheme('matrix'); // наблюдатель отключён — ничего не происходит
    assert.equal(env.canvases.length, 1);
  });
});

describe('matrix-rain: оформление темы', () => {
  const css = readFileSync(join(DOCS, '_platform', 'themes.css'), 'utf8');
  const fonts = readFileSync(join(DOCS, '_platform', 'fonts', 'fonts.css'), 'utf8');

  test('шрифт JetBrains Mono: оба файла на месте и подключены', () => {
    for (const subset of ['latin', 'cyrillic']) {
      const file = `jetbrains-mono-${subset}.woff2`;
      const path = join(DOCS, '_platform', 'fonts', file);
      assert.ok(existsSync(path), `нет ${file}`);
      assert.equal(readFileSync(path).subarray(0, 4).toString(), 'wOF2', `${file} — не woff2`);
      assert.ok(fonts.includes(file), `${file} не подключён в fonts.css`);
    }
    assert.match(fonts, /font-family: 'JetBrains Mono'[\s\S]*?font-weight: 400 700/);
  });

  test('лицензия шрифта лежит рядом', () => {
    const licenses = readFileSync(join(DOCS, '_platform', 'fonts', 'LICENSES.txt'), 'utf8');
    assert.match(licenses, /JetBrains Mono/);
    assert.match(licenses, /Copyright 2020 The JetBrains Mono Project Authors/);
  });

  test('матрица берёт JetBrains Mono, остальные темы — нет', () => {
    const start = css.indexOf('[data-theme="matrix"] {');
    const block = css.slice(start, css.indexOf('}', start));
    assert.match(block, /--font-ui: 'JetBrains Mono'/);
    assert.match(block, /--font-display: 'JetBrains Mono'/);
    assert.match(block, /monospace/);
    for (const id of ['dark', 'light', 'newyear']) {
      const s = css.indexOf(`[data-theme="${id}"] {`);
      assert.ok(!css.slice(s, css.indexOf('}', s)).includes('JetBrains'), `${id}: лишний шрифт`);
    }
  });

  test('слои: дождь под вуалью, вуаль под страницей', () => {
    const z = (selector) => Number(
      new RegExp(`${selector.replace(/[.[\]"=\-:]/g, '\\$&')}\\s*\\{[^}]*z-index:\\s*(\\d+)`).exec(css)?.[1],
    );
    assert.equal(z('.matrix-rain'), 0);
    // Страница поднята над эффектом и для «Матрицы», и для новогоднего снега.
    const pageRule = /((?:\[data-theme="[a-z]+"\] \.page,?\s*)+)\{[^}]*z-index:\s*2/.exec(css);
    assert.ok(pageRule, 'нет общего правила для .page');
    for (const theme of ['matrix', 'newyear', 'halloween', 'spring']) {
      assert.ok(pageRule[1].includes(`[data-theme="${theme}"] .page`), `${theme}: страница не поднята`);
    }
    assert.match(css, /\[data-theme="matrix"\] body::before,\s*\[data-theme="matrix"\] body::after\s*\{[^}]*z-index:\s*1/);
  });

  test('мигающее подчёркивание отключается при reduced-motion и скрыто вне матрицы', () => {
    assert.match(css, /\.logo \.cursor \{ display: none; \}/);
    assert.match(css, /prefers-reduced-motion: reduce\)[\s\S]*\.logo \.cursor \{ animation: none; \}/);
  });
});
