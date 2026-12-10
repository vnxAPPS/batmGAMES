/**
 * Снег для новогодней темы — на готовой библиотеке tsParticles (MIT).
 *
 * Свой движок не пишем: падение, покачивание, вращение и разлёт от курсора
 * делает tsParticles (docs/_platform/vendor/tsparticles.bundle.min.js, v3.9.1).
 * Здесь только настройки и загрузка:
 *   - снежинки разных размеров и трёх видов (кристаллы) плюс мелкие точки;
 *   - плавное падение, покачивание из стороны в сторону, медленное вращение;
 *   - снежинки разлетаются от курсора (repulse), события берутся с окна,
 *     поэтому холст может лежать под страницей и не перехватывать касания.
 *
 * Библиотека грузится только когда нужна тема, и только из нашего же
 * каталога — без сторонних CDN, чтобы работало и в Telegram.
 */

export const ENGINE_URL = new URL('./vendor/tsparticles.bundle.min.js', import.meta.url).href;
export const SNOW_ID = 'batm-snow';

/** Три вида кристаллов: лучи, лучи с веточками, лучи с кольцом в центре. */
const FLAKES = {
  rays:
    '<path d="M16 3v26M5 9.5l22 13M5 22.5l22-13"/>',
  branches:
    '<path d="M16 3v26M5 9.5l22 13M5 22.5l22-13"/>' +
    '<path d="M12.5 6.5L16 10l3.5-3.5M12.5 25.5L16 22l3.5 3.5M5.8 13.2l4.7.5-1.4-4.6M26.2 18.8l-4.7-.5 1.4 4.6M5.8 18.8l4.7-.5-1.4 4.6M26.2 13.2l-4.7.5 1.4-4.6"/>',
  ring:
    '<path d="M16 3v26M5 9.5l22 13M5 22.5l22-13"/><circle cx="16" cy="16" r="4.2"/>',
};

/** SVG-кристалл как data-URI: работает без запросов и одинаково на всех устройствах. */
export function flakeDataUri(kind) {
  const body = FLAKES[kind];
  if (!body) throw new Error(`snow: unknown flake "${kind}"`);
  const svg =
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32" fill="none" ' +
    'stroke="#fff" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">' +
    `${body}</svg>`;
  return `data:image/svg+xml;charset=utf-8,${encodeURIComponent(svg)}`;
}

export const FLAKE_KINDS = Object.keys(FLAKES);

/** Сколько снежинок на экране такого размера: густо на мониторе, бережно на телефоне. */
export function flakeCount(width, height) {
  const count = Math.round((width * height) / 14000);
  return Math.min(120, Math.max(36, count));
}

/**
 * Настройки tsParticles. Чистая функция — её проверяют юнит-тесты.
 */
export function snowOptions({ width = 1280, height = 720 } = {}) {
  return {
    fullScreen: { enable: true, zIndex: 0 },
    background: { color: { value: 'transparent' } },
    fpsLimit: 45,
    pauseOnBlur: true,
    pauseOnOutsideViewport: true,
    detectRetina: true,
    particles: {
      number: { value: flakeCount(width, height), density: { enable: false } },
      color: { value: '#ffffff' },
      shape: {
        // Кристаллы разных видов и обычные мягкие точки.
        type: ['image', 'image', 'circle'],
        options: {
          image: FLAKE_KINDS.map((kind) => ({
            src: flakeDataUri(kind), width: 32, height: 32, replaceColor: false,
          })),
        },
      },
      opacity: { value: { min: 0.35, max: 0.95 } },
      // Мелких больше, чем крупных: у далёких снежинок меньше размер и скорость.
      size: { value: { min: 3, max: 15 } },
      rotate: {
        value: { min: 0, max: 360 },
        direction: 'random',
        animation: { enable: true, speed: { min: 2, max: 8 }, sync: false },
      },
      move: {
        enable: true,
        direction: 'bottom',
        speed: { min: 0.5, max: 1.7 },
        straight: false,
        random: false,
        outModes: { default: 'out' },
      },
      // Покачивание: снежинка плавно уходит в сторону и возвращается.
      wobble: {
        enable: true,
        distance: 24,
        speed: { min: -6, max: 6 },
      },
    },
    interactivity: {
      detectsOn: 'window',
      events: { onHover: { enable: true, mode: 'repulse' }, resize: { enable: true } },
      modes: { repulse: { distance: 130, duration: 0.5, speed: 0.8, factor: 4, easing: 'ease-out-quad' } },
    },
  };
}

let loading = null;

/** Подключает движок один раз и отдаёт глобальный tsParticles. */
export function loadEngine({ doc = globalThis.document, win = globalThis.window } = {}) {
  if (loading) return loading;
  loading = new Promise((resolve, reject) => {
    const script = doc.createElement('script');
    script.src = ENGINE_URL;
    script.async = true;
    script.onload = async () => {
      try {
        if (!win.tsParticles || typeof win.loadFull !== 'function') throw new Error('snow: engine missing');
        // Бандл отдаёт движок и загрузчик плагинов отдельно: без loadFull у частиц нет ни цвета, ни формы.
        await win.loadFull(win.tsParticles);
        resolve(win.tsParticles);
      } catch (error) {
        loading = null;
        reject(error);
      }
    };
    script.onerror = () => { loading = null; reject(new Error('snow: engine failed to load')); };
    doc.head.append(script);
  });
  return loading;
}

function reducedMotion(win) {
  return Boolean(win.matchMedia?.('(prefers-reduced-motion: reduce)').matches);
}

/**
 * Запускает снег. Возвращает { stop }; stop работает и пока движок ещё грузится.
 * При prefers-reduced-motion ничего не запускается.
 */
export function startSnow({ doc = globalThis.document, win = globalThis.window, engine = loadEngine } = {}) {
  if (!doc || !win || reducedMotion(win)) return { stop() {}, started: Promise.resolve(false) };

  let cancelled = false;
  let container = null;

  const started = engine({ doc, win })
    .then((ts) => ts.load({
      id: SNOW_ID,
      options: snowOptions({ width: win.innerWidth, height: win.innerHeight }),
    }))
    .then((loaded) => {
      container = loaded;
      // stop() мог прийти, пока движок грузился.
      if (cancelled) { loaded?.destroy?.(); return false; }
      return true;
    })
    .catch((error) => { console.info('snow:', error?.message); return false; });

  return {
    started,
    stop() {
      cancelled = true;
      container?.destroy?.();
      container = null;
    },
  };
}
