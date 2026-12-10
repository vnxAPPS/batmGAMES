/**
 * Эффекты фона по теме: «Матрица» — цифровой дождь, «Новогодняя» — снег.
 *
 * Один наблюдатель за атрибутом data-theme: тема сменилась — старый эффект
 * останавливается, новый запускается. Так любой способ выбрать тему
 * (?theme=, домен, шестерёнка, праздничное предложение) работает одинаково.
 *
 * Новый праздник: добавить тему в theme.js и themes.css и сюда — её эффект.
 * Эффект — функция, которая запускается и возвращает { stop }.
 */

import { startRain } from './matrix-rain.js';
import { startSnow } from './snow.js';

export const EFFECTS = {
  matrix: startRain,
  newyear: startSnow,
};

export function bindThemeEffects({
  doc = globalThis.document, win = globalThis.window, effects = EFFECTS,
} = {}) {
  const root = doc.documentElement;
  let current = null; // { theme, run }

  const stop = () => { current?.run.stop(); current = null; };

  const sync = () => {
    const theme = root.dataset.theme;
    if (current?.theme === theme) return;
    stop();
    const start = effects[theme];
    if (start) current = { theme, run: start({ doc, win }) };
  };

  const observer = new win.MutationObserver(sync);
  observer.observe(root, { attributes: true, attributeFilter: ['data-theme'] });
  sync();

  return () => { observer.disconnect(); stop(); };
}
