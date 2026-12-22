/**
 * Персонаж игрока: единая отрисовка для игр, профиля и редактора.
 *
 * Стили:
 *   classic — обычный разноцветный герой (как раньше);
 *   matrix  — тёмная фигура с неоново-зелёным контуром и цифровыми глазами.
 *
 * Размер `size` — высота героя целиком; (x, y) — его центр.
 * Модуль не знает про DOM и Telegram: рисует в любой 2D-контекст.
 */

export const MATRIX_NEON = '#00ff66';
export const MATRIX_BODY = '#03190c';
export const MATRIX_DARK = '#01120a';

export const DEFAULT_CHARACTER = {
  legs_color: '#2d4fd6',
  torso_color: '#22c55e',
  arms_color: '#ffd23e',
  head_color: '#ffd23e',
  hair_style: 'default',
  face_emotion: 'smile',
  name: '',
  style: 'classic',
};

export function normalizeCharacter(character) {
  return { ...DEFAULT_CHARACTER, ...(character || {}) };
}

export function isMatrix(character) {
  return normalizeCharacter(character).style === 'matrix';
}

/** Нарисовать героя высотой `size` с центром в (x, y). */
export function drawCharacter(ctx, x, y, size = 40, character = DEFAULT_CHARACTER) {
  const char = normalizeCharacter(character);
  const matrix = char.style === 'matrix';
  const neon = MATRIX_NEON;
  const line = Math.max(1, size * 0.045);

  if (matrix) {
    // Тёмная подложка: неон на светлой теме без неё почти не читается.
    ctx.fillStyle = 'rgba(1, 18, 10, 0.92)';
    ctx.fillRect(x - size * 0.56, y - size * 0.62, size * 1.12, size * 1.3);

    ctx.save();
    ctx.shadowColor = neon;
    ctx.shadowBlur = size * 0.28;
  }

  const part = (px, py, w, h, color) => {
    ctx.fillStyle = matrix ? MATRIX_BODY : color;
    ctx.fillRect(px, py, w, h);
    if (matrix) {
      ctx.strokeStyle = neon;
      ctx.lineWidth = line;
      ctx.strokeRect(px + line / 2, py + line / 2, w - line, h - line);
    }
  };

  // Ноги
  part(x - size * 0.25, y + size * 0.5, size * 0.5, size * 0.5, char.legs_color);
  // Торс
  part(x - size * 0.33, y, size * 0.66, size * 0.5, char.torso_color);
  // Руки
  part(x - size * 0.5, y + size * 0.16, size * 0.16, size * 0.33, char.arms_color);
  part(x + size * 0.33, y + size * 0.16, size * 0.16, size * 0.33, char.arms_color);
  // Голова
  part(x - size * 0.33, y - size * 0.5, size * 0.66, size * 0.5, char.head_color);

  // Причёска
  if (matrix) {
    ctx.fillStyle = MATRIX_DARK;
    ctx.fillRect(x - size * 0.33, y - size * 0.5 - size * 0.16, size * 0.66, size * 0.16);
    ctx.strokeStyle = neon;
    ctx.lineWidth = line;
    ctx.strokeRect(x - size * 0.33 + line / 2, y - size * 0.5 - size * 0.16 + line / 2,
      size * 0.66 - line, size * 0.16 - line);
  } else {
    ctx.fillStyle = '#3d2817';
    ctx.fillRect(x - size * 0.33, y - size * 0.5 - size * 0.16, size * 0.66, size * 0.16);
  }

  // Глаза
  if (matrix) {
    ctx.fillStyle = neon;
    const eyeW = size * 0.12;
    const eyeH = size * 0.09;
    ctx.fillRect(x - size * 0.16, y - size * 0.33, eyeW, eyeH);
    ctx.fillRect(x + size * 0.08, y - size * 0.33, eyeW, eyeH);
    // Скан-линия поперёк корпуса — узнаваемый штрих «матрицы».
    ctx.globalAlpha = 0.35;
    ctx.fillRect(x - size * 0.5, y + size * 0.22, size, Math.max(1, size * 0.03));
    ctx.globalAlpha = 1;
  } else {
    ctx.fillStyle = '#000';
    ctx.fillRect(x - size * 0.16, y - size * 0.33, size * 0.12, size * 0.12);
    ctx.fillRect(x + size * 0.08, y - size * 0.33, size * 0.12, size * 0.12);
  }

  if (matrix) ctx.restore();
}
