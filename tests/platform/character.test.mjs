import { test, describe } from 'node:test';
import assert from 'node:assert/strict';

import {
  DEFAULT_CHARACTER, MATRIX_BODY, MATRIX_NEON, MATRIX_DARK,
  drawCharacter, isMatrix, normalizeCharacter,
} from '../../docs/_platform/character.js';

/**
 * Минимальный 2D-контекст: запоминает операции, этого достаточно,
 * чтобы проверить цвета, контуры и сохранение/восстановление состояния.
 */
function fakeCtx() {
  const calls = [];
  const ctx = {
    calls,
    fillStyle: '',
    strokeStyle: '',
    lineWidth: 1,
    shadowColor: '',
    shadowBlur: 0,
    globalAlpha: 1,
    save() { calls.push(['save']); },
    restore() { calls.push(['restore']); },
    fillRect(x, y, w, h) { calls.push(['fillRect', this.fillStyle, x, y, w, h]); },
    strokeRect(x, y, w, h) { calls.push(['strokeRect', this.strokeStyle, x, y, w, h]); },
  };
  return ctx;
}

const fills = (ctx) => ctx.calls.filter((c) => c[0] === 'fillRect').map((c) => c[1]);
const strokes = (ctx) => ctx.calls.filter((c) => c[0] === 'strokeRect').map((c) => c[1]);
const kinds = (ctx) => ctx.calls.map((c) => c[0]);

describe('character: нормализация', () => {
  test('пустой персонаж получает значения по умолчанию', () => {
    assert.deepEqual(normalizeCharacter(null), DEFAULT_CHARACTER);
    assert.equal(normalizeCharacter({}).style, 'classic');
  });

  test('сохранённые поля перекрывают значения по умолчанию', () => {
    const c = normalizeCharacter({ head_color: '#ff0000', style: 'matrix' });
    assert.equal(c.head_color, '#ff0000');
    assert.equal(c.torso_color, DEFAULT_CHARACTER.torso_color);
    assert.equal(c.style, 'matrix');
  });

  test('isMatrix узнаёт только матрицу', () => {
    assert.equal(isMatrix({ style: 'matrix' }), true);
    assert.equal(isMatrix({ style: 'classic' }), false);
    assert.equal(isMatrix(undefined), false);
  });
});

describe('character: классический стиль', () => {
  test('рисует четыре части цветами игрока', () => {
    const ctx = fakeCtx();
    drawCharacter(ctx, 50, 50, 40, { ...DEFAULT_CHARACTER });
    const used = fills(ctx);
    for (const key of ['legs_color', 'torso_color', 'arms_color', 'head_color']) {
      assert.ok(used.includes(DEFAULT_CHARACTER[key]), `нет цвета ${key}: ${used.join(', ')}`);
    }
  });

  test('не включает неоновый контур и тень', () => {
    const ctx = fakeCtx();
    drawCharacter(ctx, 50, 50, 40, { style: 'classic' });
    assert.equal(strokes(ctx).length, 0, 'лишние контуры в классике');
    assert.equal(ctx.shadowBlur, 0);
    assert.ok(!fills(ctx).includes(MATRIX_BODY));
  });

  test('не трогает состояние контекста без нужды', () => {
    const ctx = fakeCtx();
    drawCharacter(ctx, 50, 50, 40, { style: 'classic' });
    assert.equal(kinds(ctx).includes('save'), false);
    assert.equal(kinds(ctx).includes('restore'), false);
  });
});

describe('character: стиль матрица', () => {
  const matrixChar = { ...DEFAULT_CHARACTER, style: 'matrix' };

  test('все части тела тёмные — цвета игрока не протекают', () => {
    const ctx = fakeCtx();
    drawCharacter(ctx, 50, 50, 40, matrixChar);
    const body = fills(ctx).filter((c) => c === MATRIX_BODY);
    assert.ok(body.length >= 5, `ожидались ноги, торс, руки, голова и причёска; получено ${body.length}`);
    const leaked = fills(ctx).filter((c) => Object.values(DEFAULT_CHARACTER).includes(c));
    assert.deepEqual(leaked, [], `цвета классики в матрице: ${leaked.join(', ')}`);
  });

  test('каждая часть обведена неоном', () => {
    const ctx = fakeCtx();
    drawCharacter(ctx, 50, 50, 40, matrixChar);
    const outline = strokes(ctx);
    assert.ok(outline.length >= 5, `контуров: ${outline.length}`);
    assert.ok(outline.every((c) => c === MATRIX_NEON));
    assert.ok(ctx.lineWidth >= 1);
  });

  test('подложка рисуется до фигуры, а тень снимается restore', () => {
    const ctx = fakeCtx();
    drawCharacter(ctx, 50, 50, 40, matrixChar);
    // Подложка нужна, чтобы неон читался на светлой теме.
    const first = ctx.calls[0];
    assert.equal(first[0], 'fillRect');
    assert.match(first[1], /^rgba\(1, 18, 10/);
    // save/restore парные: тень не остаётся на вызывающем контексте.
    assert.ok(kinds(ctx).includes('save'));
    assert.equal(kinds(ctx).filter((k) => k === 'save').length, 1);
    assert.equal(kinds(ctx).at(-1), 'restore');
  });

  test('причёска тёмная с неоновой кромкой', () => {
    const ctx = fakeCtx();
    drawCharacter(ctx, 50, 50, 40, matrixChar);
    assert.ok(fills(ctx).includes(MATRIX_DARK), 'нет тёмной причёски');
  });

  test('размер масштабирует контур, но не ломает малый герой', () => {
    for (const size of [8, 18, 40, 120]) {
      const ctx = fakeCtx();
      drawCharacter(ctx, 0, 0, size, matrixChar);
      assert.ok(ctx.lineWidth >= 1, `size=${size}: контур исчез`);
    }
  });
});
