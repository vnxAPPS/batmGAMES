// Test doubles for the browser and Telegram, so the platform SDK runs under
// `node --test` without a browser.

export class MemoryStorage {
  constructor(entries = {}) { this.map = new Map(Object.entries(entries)); }
  get length() { return this.map.size; }
  key(i) { return [...this.map.keys()][i] ?? null; }
  getItem(k) { return this.map.has(k) ? this.map.get(k) : null; }
  setItem(k, v) { this.map.set(k, String(v)); }
  removeItem(k) { this.map.delete(k); }
  clear() { this.map.clear(); }
}

/** A Telegram.WebApp stand-in that records what the SDK asked of it. */
export function fakeTelegram({
  version = '8.0',
  platform = 'android',
  user = { id: 42, first_name: 'Анна', username: 'anna', language_code: 'ru' },
  cloud = {},
} = {}) {
  const calls = [];
  const cloudMap = new Map(Object.entries(cloud));
  const handlers = new Set();
  const cmp = (a, b) => {
    const pa = a.split('.').map(Number); const pb = b.split('.').map(Number);
    for (let i = 0; i < Math.max(pa.length, pb.length); i++) {
      const d = (pa[i] || 0) - (pb[i] || 0);
      if (d) return d;
    }
    return 0;
  };
  const later = (fn) => setTimeout(fn, 0);
  const tg = {
    version,
    platform,
    colorScheme: 'dark',
    initData: platform === 'unknown' ? '' : 'query_id=1&user=...',
    initDataUnsafe: platform === 'unknown' ? {} : { user },
    safeAreaInset: { top: 24, bottom: 16, left: 0, right: 0 },
    contentSafeAreaInset: { top: 40, bottom: 0, left: 0, right: 0 },
    viewportStableHeight: 700,
    isVersionAtLeast: (v) => cmp(version, v) >= 0,
    ready: () => calls.push('ready'),
    expand: () => calls.push('expand'),
    close: () => calls.push('close'),
    disableVerticalSwipes: () => calls.push('disableVerticalSwipes'),
    enableVerticalSwipes: () => calls.push('enableVerticalSwipes'),
    setHeaderColor: (c) => calls.push(`header:${c}`),
    setBackgroundColor: (c) => calls.push(`background:${c}`),
    onEvent: (name) => calls.push(`on:${name}`),
    openLink: (u) => calls.push(`openLink:${u}`),
    openTelegramLink: (u) => calls.push(`openTelegramLink:${u}`),
    HapticFeedback: {
      impactOccurred: (s) => calls.push(`impact:${s}`),
      notificationOccurred: (s) => calls.push(`notify:${s}`),
      selectionChanged: () => calls.push('selection'),
    },
    BackButton: {
      visible: false,
      onClick: (h) => { handlers.add(h); calls.push('back:onClick'); },
      offClick: (h) => { handlers.delete(h); calls.push('back:offClick'); },
      show() { this.visible = true; calls.push('back:show'); },
      hide() { this.visible = false; calls.push('back:hide'); },
      tap() { handlers.forEach((h) => h()); },
    },
    CloudStorage: {
      setItem: (k, v, cb) => later(() => { cloudMap.set(k, v); calls.push(`cloud:set:${k}`); cb?.(null, true); }),
      getItem: (k, cb) => later(() => cb?.(null, cloudMap.get(k) ?? '')),
      getItems: (ks, cb) => later(() => cb?.(null, Object.fromEntries(ks.map((k) => [k, cloudMap.get(k) ?? ''])))),
      getKeys: (cb) => later(() => cb?.(null, [...cloudMap.keys()])),
      removeItem: (k, cb) => later(() => { cloudMap.delete(k); calls.push(`cloud:remove:${k}`); cb?.(null, true); }),
    },
  };
  return { tg, calls, cloudMap };
}

/** Installs window, document and localStorage globals; returns a restore. */
export function installBrowser({ tg = null, storage = new MemoryStorage(), language = 'ru-RU' } = {}) {
  const props = new Map();
  const style = { vars: {}, setProperty(k, v) { this.vars[k] = v; } };
  const listeners = {};
  const window = {
    Telegram: tg ? { WebApp: tg } : undefined,
    document: { documentElement: { dataset: {}, style }, visibilityState: 'visible' },
    addEventListener: (n, fn) => { (listeners[n] ||= []).push(fn); },
    history: { back: () => { window.wentBack = true; } },
    open: (u) => { window.opened = u; },
  };
  for (const [k, v] of Object.entries({ window, localStorage: storage, navigator: { language } })) {
    props.set(k, Object.getOwnPropertyDescriptor(globalThis, k));
    Object.defineProperty(globalThis, k, { value: v, configurable: true, writable: true });
  }
  return {
    window,
    storage,
    style,
    listeners,
    restore() {
      for (const [k, d] of props) {
        if (d) Object.defineProperty(globalThis, k, d);
        else delete globalThis[k];
      }
    },
  };
}

export const tick = (ms = 0) => new Promise((r) => setTimeout(r, ms));
