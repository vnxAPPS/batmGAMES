/**
 * Общая часть частиц для эффектов тем (снег, летучие мыши, лепестки).
 *
 * Движок — готовая библиотека tsParticles (MIT, v3.9.1), лежит у нас в
 * docs/_platform/vendor/ и грузится только когда нужна тема. Сторонних CDN нет,
 * поэтому работает и в Telegram, и без интернета до чужих серверов.
 */

export const ENGINE_URL = new URL('./vendor/tsparticles.bundle.min.js', import.meta.url).href;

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
        if (!win.tsParticles || typeof win.loadFull !== 'function') throw new Error('particles: engine missing');
        // Бандл отдаёт движок и загрузчик плагинов отдельно: без loadFull у частиц нет ни цвета, ни формы.
        await win.loadFull(win.tsParticles);
        resolve(win.tsParticles);
      } catch (error) {
        loading = null;
        reject(error);
      }
    };
    script.onerror = () => { loading = null; reject(new Error('particles: engine failed to load')); };
    doc.head.append(script);
  });
  return loading;
}

export function reducedMotion(win) {
  return Boolean(win?.matchMedia?.('(prefers-reduced-motion: reduce)').matches);
}

/**
 * Запускает контейнер частиц. Возвращает { stop, started }: stop работает и пока
 * движок ещё грузится, started — промис «запустилось ли». При
 * prefers-reduced-motion ничего не запускается.
 */
export function startParticles({
  doc = globalThis.document, win = globalThis.window, engine = loadEngine, id, options,
} = {}) {
  if (!doc || !win || reducedMotion(win)) return { stop() {}, started: Promise.resolve(false) };

  let cancelled = false;
  let container = null;

  const started = engine({ doc, win })
    .then((ts) => ts.load({ id, options }))
    .then((loaded) => {
      container = loaded;
      // stop() мог прийти, пока движок грузился.
      if (cancelled) { loaded?.destroy?.(); return false; }
      return true;
    })
    .catch((error) => { console.info('particles:', error?.message); return false; });

  return {
    started,
    stop() {
      cancelled = true;
      container?.destroy?.();
      container = null;
    },
  };
}

/**
 * Общая основа настроек: холст на весь экран под страницей, без фона,
 * разлёт от курсора, пауза в фоне. Эффекты дописывают свои particles.
 */
export function baseOptions({ fps = 45, repulse = {} } = {}) {
  return {
    fullScreen: { enable: true, zIndex: 0 },
    background: { color: { value: 'transparent' } },
    fpsLimit: fps,
    pauseOnBlur: true,
    pauseOnOutsideViewport: true,
    detectRetina: true,
    interactivity: {
      detectsOn: 'window', // события берём с окна, а холст лежит под страницей
      events: { onHover: { enable: true, mode: 'repulse' }, resize: { enable: true } },
      modes: {
        repulse: {
          distance: 130, duration: 0.5, speed: 0.8, factor: 4, easing: 'ease-out-quad', ...repulse,
        },
      },
    },
  };
}
