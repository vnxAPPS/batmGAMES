/**
 * The batmGAMES catalogue: docs/games.json read, checked and turned into
 * links. The page (index.html), the game shell (play.html) and the tests
 * all use this one module, so a game is described in exactly one place.
 */

export const TYPES = ['module', 'page', 'app'];
export const STATUSES = ['live', 'soon', 'hidden'];
export const CATEGORIES = ['arcade', 'puzzle', 'strategy', 'rhythm', 'education'];
const SLUG = /^[a-z0-9][a-z0-9-]{0,39}$/;
const URL_PATH = /^[a-z0-9][a-z0-9/_.-]*\/$/;
const COLOR = /^#[0-9A-Fa-f]{6}$/;
const ICON = /^[a-z0-9][a-z0-9/_.-]*\.(png|webp|svg)$/;

/** Problems with a catalogue, as readable strings; empty when it is fine. */
export function validateCatalog(data) {
  const errors = [];
  if (!data || typeof data !== 'object') return ['catalogue is not an object'];
  if (data.version !== 1) errors.push('version must be 1');
  if (!Array.isArray(data.games)) return [...errors, 'games must be a list'];
  const seen = new Set();
  data.games.forEach((g, i) => {
    const at = `games[${i}]${g?.slug ? ` (${g.slug})` : ''}`;
    if (!g || typeof g !== 'object') { errors.push(`${at}: not an object`); return; }
    if (!SLUG.test(g.slug ?? '')) errors.push(`${at}: bad slug`);
    if (seen.has(g.slug)) errors.push(`${at}: duplicate slug`);
    seen.add(g.slug);
    if (!TYPES.includes(g.type)) errors.push(`${at}: type must be one of ${TYPES.join(', ')}`);
    if (!STATUSES.includes(g.status)) errors.push(`${at}: status must be one of ${STATUSES.join(', ')}`);
    if (!CATEGORIES.includes(g.category)) errors.push(`${at}: unknown category`);
    for (const field of ['title', 'description']) {
      const t = g[field];
      if (!t || typeof t !== 'object' || !t.ru || !t.en) errors.push(`${at}: ${field} needs ru and en`);
    }
    if (typeof g.emoji !== 'string' || !g.emoji) errors.push(`${at}: emoji missing`);
    if (g.icon !== undefined && (!ICON.test(g.icon) || g.icon.includes('..'))) {
      errors.push(`${at}: icon must be a relative image path like "folder/logo.png"`);
    }
    if (!COLOR.test(g.color ?? '')) errors.push(`${at}: color must be #RRGGBB`);
    if (g.type === 'module' && g.url) errors.push(`${at}: a module has no url, play.html runs it`);
    if (g.type !== 'module' && !URL_PATH.test(g.url ?? '')) errors.push(`${at}: ${g.type} needs a url like "folder/"`);
    if (g.badge && !['play', 'new'].includes(g.badge)) errors.push(`${at}: unknown badge`);
  });
  return errors;
}

/** The link a card opens, relative to the catalogue page. */
export function hrefFor(game) {
  return game.type === 'module' ? `play.html?game=${encodeURIComponent(game.slug)}` : game.url;
}

/** Live games first, then the ones coming soon; hidden ones left out. */
export function sections(data) {
  const games = data.games.filter((g) => g.status !== 'hidden');
  return {
    live: games.filter((g) => g.status === 'live'),
    soon: games.filter((g) => g.status === 'soon'),
  };
}

/** The live canvas module with this slug, or null. */
export function playableModule(data, slug) {
  return data.games.find((g) => g.slug === slug && g.type === 'module' && g.status === 'live') ?? null;
}

/** Fetches and checks games.json; throws with the problems when it is broken. */
export async function loadCatalog(url = new URL('../games.json', import.meta.url)) {
  const res = await fetch(url, { cache: 'no-cache' });
  if (!res.ok) throw new Error(`games.json: HTTP ${res.status}`);
  const data = await res.json();
  const errors = validateCatalog(data);
  if (errors.length) throw new Error(`games.json:\n${errors.join('\n')}`);
  return data;
}
