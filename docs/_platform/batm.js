/**
 * batmGAMES SDK v4
 * ─────────────────────────────────────────────────────────────────
 * One entry point for every game on the platform, whatever it is made
 * with: a canvas module in play.html, a page of its own, or a Flutter web
 * build. It works inside Telegram and in a plain browser alike.
 *
 *   import batm from '/_platform/batm.js';   // or window.batm
 *   await batm.init();
 *   batm.user()                    → { id, username, first_name, language_code }
 *   batm.lang                      → 'ru' | 'en'
 *   batm.t({ ru: 'Привет', en: 'Hi' })
 *   batm.store.get(key, def) / set(key, value) / remove(key)
 *   batm.records.save(slug, score) → true when it beats the best
 *   batm.records.get(slug)         → { score, date, meta } | null
 *   batm.character.get() / set(c)
 *   batm.haptic('light' | 'medium' | 'heavy' | 'success' | 'error' | 'warning' | 'selection')
 *   batm.back.show(handler) / hide()
 *   batm.safeArea()                → { top, right, bottom, left } in CSS px
 *
 * Saves live in localStorage and, inside Telegram, are mirrored to the
 * player's Telegram CloudStorage, so progress follows them to every device.
 * ─────────────────────────────────────────────────────────────────
 */

export const VERSION = '4.0.0';

/** CloudStorage limits from the Bot API. */
export const CLOUD_KEY = /^[A-Za-z0-9_-]{1,128}$/;
export const CLOUD_VALUE_MAX = 4096;
const LOCAL_PREFIX = 'batm:';
const MIGRATED_FLAG = 'batm:migrated:v4';

const env = {
  get window() { return globalThis.window; },
  get tg() { return globalThis.window?.Telegram?.WebApp ?? null; },
  get storage() {
    try { return globalThis.localStorage ?? null; } catch { return null; }
  },
  now: () => Date.now(),
};

/** Test hook: replace the clock. */
export function _setClock(fn) { env.now = fn; }

function inTelegram() {
  const tg = env.tg;
  return !!tg && !!tg.platform && tg.platform !== 'unknown';
}

function versionAtLeast(v) {
  const tg = env.tg;
  try { return !!tg?.isVersionAtLeast?.(v); } catch { return false; }
}

// ── Language ─────────────────────────────────────────────────────

/** The player's language: Telegram's, else the browser's; Russian or English. */
export function detectLang() {
  const code = env.tg?.initDataUnsafe?.user?.language_code
    || globalThis.navigator?.language
    || 'ru';
  return String(code).toLowerCase().startsWith('ru') ? 'ru' : 'en';
}

/**
 * Picks the string for the current language from `{ ru, en }`, falling back
 * to Russian, then to the first value. A plain string passes through.
 */
export function translate(text, lang = detectLang()) {
  if (text == null) return '';
  if (typeof text === 'string') return text;
  return text[lang] ?? text.ru ?? text.en ?? Object.values(text)[0] ?? '';
}

// ── Storage ──────────────────────────────────────────────────────

/** A storage key the Telegram cloud accepts. */
export function isCloudKey(key) {
  return typeof key === 'string' && CLOUD_KEY.test(key);
}

function readLocal(key) {
  const raw = env.storage?.getItem(LOCAL_PREFIX + key);
  if (raw == null) return null;
  try {
    const entry = JSON.parse(raw);
    return entry && typeof entry === 'object' && 't' in entry ? entry : null;
  } catch { return null; }
}

function writeLocal(key, entry) {
  try { env.storage?.setItem(LOCAL_PREFIX + key, JSON.stringify(entry)); }
  catch { /* quota or private mode: the cloud copy still holds it */ }
}

/** Per-prefix merge rules; records keep the higher score whatever the clock says. */
const mergers = [
  {
    test: (key) => key.startsWith('rec_'),
    merge: (local, remote) => {
      const ls = local?.v?.score ?? -Infinity;
      const rs = remote?.v?.score ?? -Infinity;
      return rs > ls ? remote : local;
    },
  },
];

/** Which of two saved entries wins: the merge rule for the key, else the newer. */
export function mergeEntry(key, local, remote) {
  if (!remote) return local;
  if (!local) return remote;
  const rule = mergers.find((m) => m.test(key));
  if (rule) return rule.merge(local, remote);
  return (remote.t ?? 0) > (local.t ?? 0) ? remote : local;
}

function sameEntry(a, b) {
  if (!a || !b) return false;
  return a.t === b.t && JSON.stringify(a.v) === JSON.stringify(b.v);
}

function cloud() {
  const tg = env.tg;
  if (!inTelegram() || !tg?.CloudStorage || !versionAtLeast('6.9')) return null;
  return tg.CloudStorage;
}

function cloudCall(method, ...args) {
  const cs = cloud();
  if (!cs) return Promise.resolve(null);
  return new Promise((resolve) => {
    try {
      cs[method](...args, (err, result) => resolve(err ? null : result));
    } catch { resolve(null); }
  });
}

function createStore() {
  const listeners = new Set();
  const pending = new Map();
  let timer = null;
  let readyResolve;
  const ready = new Promise((r) => { readyResolve = r; });

  function flush() {
    timer = null;
    const batch = [...pending.entries()];
    pending.clear();
    for (const [key, entry] of batch) {
      if (entry === null) {
        cloudCall('removeItem', key);
        continue;
      }
      const value = JSON.stringify(entry);
      if (value.length <= CLOUD_VALUE_MAX) cloudCall('setItem', key, value);
    }
  }

  function schedule(key, entry) {
    if (!isCloudKey(key) || !cloud()) return;
    pending.set(key, entry);
    if (!timer) timer = setTimeout(flush, 400);
  }

  const store = {
    ready,

    get(key, def = null) {
      const entry = readLocal(key);
      return entry ? entry.v : def;
    },

    set(key, value) {
      const entry = { v: value, t: env.now() };
      writeLocal(key, entry);
      schedule(key, entry);
      return value;
    },

    remove(key) {
      try { env.storage?.removeItem(LOCAL_PREFIX + key); } catch { /* ignore */ }
      schedule(key, null);
    },

    /** Called after a cloud pull changed values; returns an unsubscribe. */
    onChange(fn) {
      listeners.add(fn);
      return () => listeners.delete(fn);
    },

    /** Pull the cloud copy and merge it with the local one. */
    async sync() {
      if (!cloud()) { readyResolve(); return []; }
      const keys = (await cloudCall('getKeys')) || [];
      const changed = [];
      if (keys.length) {
        const values = (await cloudCall('getItems', keys)) || {};
        for (const key of keys) {
          let remote = null;
          try { remote = values[key] ? JSON.parse(values[key]) : null; } catch { remote = null; }
          const local = readLocal(key);
          const winner = mergeEntry(key, local, remote);
          if (winner && winner !== local) {
            writeLocal(key, winner);
            changed.push(key);
          } else if (local && winner === local && !sameEntry(local, remote)) {
            schedule(key, local);
          }
        }
      }
      // Local keys the cloud has never seen go up too.
      for (const key of localKeys()) {
        if (!keys.includes(key)) {
          const local = readLocal(key);
          if (local) schedule(key, local);
        }
      }
      readyResolve();
      if (changed.length) listeners.forEach((fn) => { try { fn(changed); } catch { /* ignore */ } });
      return changed;
    },

    /** Push queued writes now (tests, page hide). */
    flush() { if (timer) { clearTimeout(timer); flush(); } },
  };

  return store;
}

function localKeys() {
  const s = env.storage;
  if (!s) return [];
  const out = [];
  for (let i = 0; i < s.length; i++) {
    const k = s.key(i);
    if (k && k.startsWith(LOCAL_PREFIX) && k !== MIGRATED_FLAG) {
      const key = k.slice(LOCAL_PREFIX.length);
      if (isCloudKey(key)) out.push(key);
    }
  }
  return out;
}

// ── Records ──────────────────────────────────────────────────────

export const SLUG = /^[a-z0-9][a-z0-9-]{0,39}$/;

function recordKey(slug) {
  if (!SLUG.test(String(slug))) throw new Error(`batm: bad game slug "${slug}"`);
  return `rec_${slug}`;
}

function createRecords(store) {
  return {
    get(slug) { return store.get(recordKey(slug), null); },

    /** Saves the score if it beats the best; true when it does. */
    save(slug, score, meta = {}) {
      const n = Number(score);
      if (!Number.isFinite(n)) return false;
      const key = recordKey(slug);
      const cur = store.get(key, null);
      if (cur && cur.score >= n) return false;
      store.set(key, { score: n, date: new Date(env.now()).toISOString(), meta });
      return true;
    },

    /** Every saved best, as { slug: record }. */
    all() {
      const out = {};
      for (const key of localKeys()) {
        if (key.startsWith('rec_')) out[key.slice(4)] = store.get(key);
      }
      return out;
    },
  };
}

// ── Migration from SDK v2/v3 keys ────────────────────────────────

/** Moves saves written by the old SDKs and games into v4 keys, once. */
export function migrateLegacy(store, records, slugs = []) {
  const s = env.storage;
  if (!s || s.getItem(MIGRATED_FLAG)) return 0;
  let moved = 0;
  const legacyChar = s.getItem('batm_character');
  if (legacyChar && store.get('char') == null) {
    try { store.set('char', JSON.parse(legacyChar)); moved++; } catch { /* ignore */ }
  }
  const best = new Map();
  const bump = (slug, score) => {
    if (!SLUG.test(slug)) return;
    const n = Number(score);
    if (Number.isFinite(n) && n > (best.get(slug) ?? -Infinity)) best.set(slug, n);
  };
  for (let i = 0; i < s.length; i++) {
    const k = s.key(i);
    if (!k) continue;
    let m = k.match(/^(?:batm_)?record_(.+)_\d+$/);
    if (m) {
      try { bump(m[1], JSON.parse(s.getItem(k))?.score); } catch { /* ignore */ }
      continue;
    }
    m = k.match(/^(?:batmGAMES_)?([a-z0-9-]+)_best$/);
    if (m && (!slugs.length || slugs.includes(m[1]))) bump(m[1], s.getItem(k));
  }
  for (const [slug, score] of best) {
    if (records.save(slug, score, { migrated: true })) moved++;
  }
  s.setItem(MIGRATED_FLAG, '1');
  return moved;
}

// ── Telegram helpers ─────────────────────────────────────────────

/** Telegram's safe areas (device + its own header), in CSS pixels. */
export function safeArea() {
  const tg = env.tg;
  const a = tg?.safeAreaInset || {};
  const c = tg?.contentSafeAreaInset || {};
  return {
    top: (a.top || 0) + (c.top || 0),
    right: (a.right || 0) + (c.right || 0),
    bottom: (a.bottom || 0) + (c.bottom || 0),
    left: (a.left || 0) + (c.left || 0),
  };
}

function applySafeArea() {
  const root = env.window?.document?.documentElement;
  if (!root) return;
  const s = safeArea();
  for (const side of ['top', 'right', 'bottom', 'left']) {
    root.style.setProperty(`--batm-safe-${side}`, `${s[side]}px`);
  }
  const h = env.tg?.viewportStableHeight;
  if (h) root.style.setProperty('--batm-vh', `${h}px`);
}

/** Haptic feedback; does nothing outside Telegram. */
export function haptic(type = 'light') {
  const hf = env.tg?.HapticFeedback;
  if (!hf || !inTelegram()) return;
  try {
    if (type === 'selection') hf.selectionChanged();
    else if (type === 'success' || type === 'error' || type === 'warning') hf.notificationOccurred(type);
    else hf.impactOccurred(type);
  } catch { /* old client */ }
}

function createBack() {
  let current = null;
  return {
    /** Shows Telegram's back button; the handler runs on tap. Returns hide. */
    show(handler) {
      const bb = env.tg?.BackButton;
      if (!bb || !inTelegram()) return () => {};
      if (current) bb.offClick(current);
      current = handler;
      bb.onClick(handler);
      bb.show();
      return () => this.hide();
    },
    hide() {
      const bb = env.tg?.BackButton;
      if (!bb) return;
      if (current) { bb.offClick(current); current = null; }
      bb.hide();
    },
    get available() { return !!env.tg?.BackButton && inTelegram(); },
  };
}

// ── The SDK object ───────────────────────────────────────────────

function createSdk() {
  const store = createStore();
  const records = createRecords(store);
  let initialized = null;

  const sdk = {
    VERSION,
    store,
    records,
    back: createBack(),
    haptic,
    safeArea,
    translate,

    get tg() { return env.tg; },
    get inTelegram() { return inTelegram(); },
    get lang() { return detectLang(); },

    t(text) { return translate(text, detectLang()); },

    user() {
      const u = env.tg?.initDataUnsafe?.user || {};
      return {
        id: u.id || 0,
        username: u.username || 'guest',
        first_name: u.first_name || translate({ ru: 'Игрок', en: 'Player' }),
        language_code: u.language_code || detectLang(),
      };
    },

    character: {
      get() { return store.get('char', null); },
      set(c) { return store.set('char', c); },
    },

    /**
     * Prepares the page: tells Telegram we're ready, opens to full height,
     * keeps a swipe in the game from closing it, sets colours and safe
     * areas, migrates old saves and pulls the cloud copy. Safe to call more
     * than once.
     */
    init(options = {}) {
      if (initialized) return initialized;
      const {
        expand = true,
        lockSwipes = true,
        headerColor,
        backgroundColor,
        slugs = [],
      } = options;
      const tg = env.tg;
      if (tg && inTelegram()) {
        try { tg.ready(); } catch { /* ignore */ }
        if (expand) { try { tg.expand(); } catch { /* ignore */ } }
        // Games lock the swipe-down-to-close gesture so a swipe in the game
        // does not close it; pages that scroll (the catalogue) unlock it,
        // since Telegram keeps the setting across page loads.
        if (versionAtLeast('7.7')) {
          try { if (lockSwipes) tg.disableVerticalSwipes(); else tg.enableVerticalSwipes(); } catch { /* ignore */ }
        }
        if (headerColor && versionAtLeast('6.1')) { try { tg.setHeaderColor(headerColor); } catch { /* ignore */ } }
        if (backgroundColor && versionAtLeast('6.1')) { try { tg.setBackgroundColor(backgroundColor); } catch { /* ignore */ } }
        for (const ev of ['safeAreaChanged', 'contentSafeAreaChanged', 'viewportChanged']) {
          try { tg.onEvent(ev, applySafeArea); } catch { /* old client */ }
        }
      }
      const root = env.window?.document?.documentElement;
      if (root) {
        root.dataset.batmLang = detectLang();
        root.dataset.batmTheme = tg?.colorScheme || 'dark';
        root.dataset.batmTelegram = inTelegram() ? '1' : '0';
      }
      applySafeArea();
      migrateLegacy(store, records, slugs);
      const w = env.window;
      if (w?.addEventListener) {
        w.addEventListener('pagehide', () => store.flush());
        w.addEventListener('visibilitychange', () => {
          if (w.document?.visibilityState === 'hidden') store.flush();
        });
      }
      initialized = store.sync().then(() => sdk);
      return initialized;
    },

    /** Closes the Mini App, or goes back in a browser. */
    close() {
      if (inTelegram()) { try { env.tg.close(); return; } catch { /* ignore */ } }
      env.window?.history?.back();
    },

    /** Opens an external link outside the Mini App. */
    openLink(url) {
      if (inTelegram() && env.tg?.openLink) { env.tg.openLink(url); return; }
      env.window?.open?.(url, '_blank', 'noopener');
    },

    /** Opens a t.me link inside Telegram. */
    openTelegramLink(url) {
      if (inTelegram() && env.tg?.openTelegramLink) { env.tg.openTelegramLink(url); return; }
      sdk.openLink(url);
    },
  };
  return sdk;
}

const batm = createSdk();

/** Test hook: a fresh SDK with its own state. */
export function _createSdk() { return createSdk(); }

if (globalThis.window && !globalThis.window.batm) globalThis.window.batm = batm;

export default batm;
