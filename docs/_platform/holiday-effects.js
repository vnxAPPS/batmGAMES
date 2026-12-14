/**
 * Эффекты праздничных тем на частицах: Хэллоуин — летучие мыши, тыквы и
 * привидения, 8 Марта — падающие лепестки и цветы. Снег — в snow.js.
 *
 * Картинки не нужны: форма `emoji` рисует их из системных эмодзи.
 * Новый праздник = новая функция настроек ниже + строка в theme-effects.js.
 */

import { baseOptions, startParticles } from './particles.js';

export const HALLOWEEN_ID = 'batm-halloween';
export const SPRING_ID = 'batm-spring';

export const HALLOWEEN_EMOJI = ['🦇', '🦇', '🎃', '👻', '🕸️'];
export const SPRING_EMOJI = ['🌸', '🌸', '🌷', '🌼', '🌺'];

/** Сколько частиц на экране такого размера: меньше, чем снега, — эмодзи крупнее. */
export function emojiCount(width, height, { min = 18, max = 56, area = 26000 } = {}) {
  return Math.min(max, Math.max(min, Math.round((width * height) / area)));
}

function emojiParticles({ emojis, count, size, speed, direction, wobble, rotate }) {
  return {
    number: { value: count, density: { enable: false } },
    shape: { type: 'emoji', options: { emoji: { value: emojis } } },
    opacity: { value: { min: 0.55, max: 0.95 } },
    size: { value: size },
    rotate: {
      value: { min: 0, max: 360 },
      direction: 'random',
      animation: { enable: true, speed: rotate, sync: false },
    },
    move: {
      enable: true,
      direction,
      speed,
      straight: false,
      random: direction === 'none',
      outModes: { default: 'out' },
    },
    wobble: { enable: true, distance: wobble, speed: { min: -5, max: 5 } },
  };
}

/** Хэллоуин: мыши и привидения неторопливо парят во все стороны, тыквы покачиваются. */
export function halloweenOptions({ width = 1280, height = 720 } = {}) {
  return {
    ...baseOptions({ fps: 40, repulse: { distance: 150 } }),
    particles: emojiParticles({
      emojis: HALLOWEEN_EMOJI,
      count: emojiCount(width, height),
      size: { min: 16, max: 34 },
      speed: { min: 0.4, max: 1.3 },
      direction: 'none',
      wobble: 30,
      rotate: { min: 1, max: 4 },
    }),
  };
}

/** 8 Марта: лепестки и цветы плавно опускаются, покачиваясь и кружась. */
export function springOptions({ width = 1280, height = 720 } = {}) {
  return {
    ...baseOptions({ fps: 40 }),
    particles: emojiParticles({
      emojis: SPRING_EMOJI,
      count: emojiCount(width, height, { min: 20, max: 60 }),
      size: { min: 14, max: 30 },
      speed: { min: 0.5, max: 1.4 },
      direction: 'bottom',
      wobble: 36,
      rotate: { min: 2, max: 7 },
    }),
  };
}

export function startHalloween({ doc = globalThis.document, win = globalThis.window, engine } = {}) {
  return startParticles({
    doc, win, engine, id: HALLOWEEN_ID,
    options: halloweenOptions({ width: win?.innerWidth, height: win?.innerHeight }),
  });
}

export function startSpring({ doc = globalThis.document, win = globalThis.window, engine } = {}) {
  return startParticles({
    doc, win, engine, id: SPRING_ID,
    options: springOptions({ width: win?.innerWidth, height: win?.innerHeight }),
  });
}
