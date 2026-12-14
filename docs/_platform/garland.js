/**
 * Гирлянда по верху страницы для новогодней темы.
 *
 * Свою гирлянду не рисуем: берём готовую библиотеку christmas-lights (MIT,
 * docs/_platform/vendor/christmas-lights.js, без зависимостей): хвойная ветка
 * с огоньками и шарами и свисающие огни. Библиотека сама рисует на холсте,
 * пропускает клики и при prefers-reduced-motion оставляет огни неподвижными.
 *
 * Грузится только на новогодней теме и только из нашего каталога.
 */

export const GARLAND_ID = 'batm-garland';
export const GARLAND_URL = new URL('./vendor/christmas-lights.js', import.meta.url).href;

/** Классы и атрибуты библиотеки: ветка с провисанием, мягкие огоньки, лёгкий ветер. */
export const GARLAND_CLASSES = 'christmas-lights cl-garland cl-swags cl-twinkle cl-wind cl-no-strands';
export const GARLAND_ATTRS = {
  'data-thickness': '28',
  'data-droop': '16',
  'data-swags': '5',
  'data-bauble-size': '5',
  'data-garland-colors': 'multicolor',
  'data-z-index': '1', // под страницей: текст и карточки остаются поверх
};

let loading = null;

/** Подключает библиотеку один раз и отдаёт window.ChristmasLights. */
export function loadGarland({ doc = globalThis.document, win = globalThis.window } = {}) {
  if (win.ChristmasLights) return Promise.resolve(win.ChristmasLights);
  if (loading) return loading;
  loading = new Promise((resolve, reject) => {
    const script = doc.createElement('script');
    script.src = GARLAND_URL;
    script.async = true;
    script.onload = () => {
      if (win.ChristmasLights) resolve(win.ChristmasLights);
      else { loading = null; reject(new Error('garland: library missing')); }
    };
    script.onerror = () => { loading = null; reject(new Error('garland: library failed to load')); };
    doc.head.append(script);
  });
  return loading;
}

/** Элемент-подложка: узкая полоса сверху экрана, касания проходят сквозь неё. */
export function createGarlandElement(doc) {
  const el = doc.createElement('div');
  el.id = GARLAND_ID;
  el.className = GARLAND_CLASSES;
  el.setAttribute('aria-hidden', 'true');
  for (const [name, value] of Object.entries(GARLAND_ATTRS)) el.setAttribute(name, value);
  return el;
}

/** Запускает гирлянду. Возвращает { stop, started }; stop работает и пока библиотека грузится. */
export function startGarland({ doc = globalThis.document, win = globalThis.window, loader = loadGarland } = {}) {
  if (!doc || !win) return { stop() {}, started: Promise.resolve(false) };

  let cancelled = false;
  let element = null;
  let lib = null;

  const started = loader({ doc, win })
    .then((library) => {
      if (cancelled) return false; // stop() пришёл, пока библиотека грузилась
      lib = library;
      element = createGarlandElement(doc);
      doc.body.prepend(element);
      lib.init?.(element);
      return true;
    })
    .catch((error) => { console.info('garland:', error?.message); return false; });

  return {
    started,
    stop() {
      cancelled = true;
      if (element) {
        try { lib?.destroy?.(element); } catch { /* уже убрано */ }
        element.remove();
        element = null;
      }
    },
  };
}
