/**
 * «Цифровой дождь» для темы «Матрица».
 *
 * Порт компонента MatrixRain сайта vnxMATRIX (matrix-nexus-site) на чистый JS:
 * тот же набор символов, скорость колонок, шлейф и вертикальная маска.
 * Отличия от оригинала: холст прозрачный (шлейф гаснет через destination-out,
 * поэтому фон страницы остаётся виден), дождь ставится на паузу в фоне
 * и не запускается при prefers-reduced-motion.
 *
 * Модель колонок (createColumns/stepColumns) не знает про DOM — её проверяют
 * юнит-тесты. Всё остальное — тонкая обвязка над canvas.
 */

export const GLYPHS =
  'アァカサタナハマヤャラワガザダバパイィキシチニヒミリヰギジヂビピウゥクスツヌフムユュルグズブヅプエェケセテネヘメレヱゲゼデベペオォコソトノホモヨョロヲゴゾドボポヴッン0123456789';

/** Цвета как на сайте: классический зелёный и светлая «голова» капли. */
export const RAIN_COLORS = { trail: '#00ff41', head: '#b8ffcb' };

/** Насколько гаснет прошлый кадр: чем меньше, тем длиннее шлейф. */
const FADE = 0.08;
const MIN_SPEED = 0.55;
const SPEED_SPREAD = 0.3;

/**
 * Параметры дождя для экрана.
 *
 * `fontSize` — размер символа и шаг колонок, `fps` — частота кадров,
 * `opacity` — общая яркость холста.
 */
export function rainSettings(width, height) {
  return { fontSize: 16, fps: 20, opacity: 0.58 };
}

export function randomGlyph(random = Math.random) {
  return GLYPHS[Math.floor(random() * GLYPHS.length)];
}

/** Колонки дождя: позиция капли (в строках), скорость и текущий символ. */
export function createColumns({ width, height, fontSize, random = Math.random }) {
  const columns = Math.max(1, Math.ceil(width / fontSize));
  const rows = height / fontSize;
  return {
    columns,
    fontSize,
    height,
    drops: Array.from({ length: columns }, () => random() * -rows),
    speeds: Array.from({ length: columns }, () => MIN_SPEED + random() * SPEED_SPREAD),
    glyphs: Array.from({ length: columns }, () => randomGlyph(random)),
  };
}

/**
 * Один шаг анимации. Двигает капли и возвращает, что нарисовать:
 * [{ x, y, glyph }] — только капли, которые уже вошли в кадр.
 */
export function stepColumns(state, random = Math.random) {
  const { columns, fontSize, height, drops, speeds, glyphs } = state;
  const heads = [];
  for (let i = 0; i < columns; i += 1) {
    const y = drops[i] * fontSize;
    // Символ меняется редко, иначе колонка мерцает как стробоскоп.
    if (random() > 0.88) glyphs[i] = randomGlyph(random);
    if (y > 0) heads.push({ x: i * fontSize, y, glyph: glyphs[i] });
    drops[i] += speeds[i];
    // Упавшая за экран капля возвращается наверх не сразу — получается разнобой.
    if (y > height && random() > 0.985) {
      drops[i] = 0;
      speeds[i] = MIN_SPEED + random() * SPEED_SPREAD;
    }
  }
  return heads;
}

// ── Браузерная часть ─────────────────────────────────────────────

const MASK = 'linear-gradient(to bottom, #000 0%, #000 55%, transparent 92%)';

function reducedMotion(win) {
  return Boolean(win.matchMedia?.('(prefers-reduced-motion: reduce)').matches);
}

/**
 * Запускает дождь на фоне страницы. Возвращает { stop }.
 * При prefers-reduced-motion ничего не рисует и ничего не создаёт.
 */
export function startRain({ doc = globalThis.document, win = globalThis.window } = {}) {
  if (!doc || !win || reducedMotion(win)) return { stop() {}, canvas: null };

  const canvas = doc.createElement('canvas');
  canvas.className = 'matrix-rain';
  canvas.setAttribute('aria-hidden', 'true');
  doc.body.prepend(canvas);
  const ctx = canvas.getContext('2d');

  let state = null;
  let settings = rainSettings(win.innerWidth, win.innerHeight);
  let frame = 0;
  let last = 0;
  let resizeTimer = 0;

  function setup() {
    const width = win.innerWidth;
    const height = win.innerHeight;
    settings = rainSettings(width, height);
    const dpr = Math.min(win.devicePixelRatio || 1, 2);
    canvas.width = Math.floor(width * dpr);
    canvas.height = Math.floor(height * dpr);
    canvas.style.width = `${width}px`;
    canvas.style.height = `${height}px`;
    canvas.style.opacity = String(settings.opacity);
    canvas.style.maskImage = MASK;
    canvas.style.webkitMaskImage = MASK;
    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    state = createColumns({ width, height, fontSize: settings.fontSize });
  }

  function draw(now) {
    frame = win.requestAnimationFrame(draw);
    const interval = 1000 / settings.fps;
    const delta = now - last;
    if (delta < interval) return;
    last = now - (delta % interval);

    const width = win.innerWidth;
    const height = win.innerHeight;
    // Шлейф: прежний кадр чуть стирается, а не закрашивается — холст прозрачный.
    ctx.globalCompositeOperation = 'destination-out';
    ctx.fillStyle = `rgba(0, 0, 0, ${FADE})`;
    ctx.fillRect(0, 0, width, height);
    ctx.globalCompositeOperation = 'source-over';

    ctx.font = `${settings.fontSize}px 'JetBrains Mono', monospace`;
    ctx.textBaseline = 'top';
    for (const { x, y, glyph } of stepColumns(state)) {
      ctx.fillStyle = RAIN_COLORS.head;
      ctx.fillText(glyph, x, y);
      ctx.fillStyle = RAIN_COLORS.trail;
      ctx.fillText(glyph, x, y - settings.fontSize);
    }
  }

  function loop() {
    if (!frame) frame = win.requestAnimationFrame(draw);
  }

  function halt() {
    if (frame) win.cancelAnimationFrame(frame);
    frame = 0;
  }

  const onResize = () => {
    win.clearTimeout(resizeTimer);
    resizeTimer = win.setTimeout(setup, 150);
  };
  // В фоновой вкладке и свёрнутом Telegram дождь незачем считать.
  const onVisibility = () => (doc.hidden ? halt() : loop());

  setup();
  loop();
  win.addEventListener('resize', onResize);
  doc.addEventListener('visibilitychange', onVisibility);

  return {
    canvas,
    stop() {
      halt();
      win.clearTimeout(resizeTimer);
      win.removeEventListener('resize', onResize);
      doc.removeEventListener('visibilitychange', onVisibility);
      canvas.remove();
    },
  };
}

/**
 * Включает дождь, пока на странице тема «Матрица», и выключает при смене.
 * Следит за атрибутом data-theme, поэтому шестерёнке ничего не нужно знать.
 */
export function bindRainToTheme({ doc = globalThis.document, win = globalThis.window } = {}) {
  const root = doc.documentElement;
  let rain = null;

  const sync = () => {
    const wanted = root.dataset.theme === 'matrix';
    if (wanted && !rain) rain = startRain({ doc, win });
    if (!wanted && rain) { rain.stop(); rain = null; }
  };

  const observer = new win.MutationObserver(sync);
  observer.observe(root, { attributes: true, attributeFilter: ['data-theme'] });
  sync();

  return () => { observer.disconnect(); rain?.stop(); rain = null; };
}
