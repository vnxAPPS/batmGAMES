// Bridge to the batmGAMES platform (docs/_platform/batm.js).
//
// The game keeps two small JSON strings: the progress save and the sound panel settings. On the
// platform they go through `batm.store` (localStorage plus a mirror in the player's Telegram
// CloudStorage, so progress follows the player to every device). Outside the platform, and for
// players who already have a save written by the stand-alone port, the original localStorage keys
// keep working: nothing about how the game looks or plays changes.

// slot -> { key: platform store key (Telegram allows only [A-Za-z0-9_-]), legacy: original key }
export const SLOTS = {
  save: { key: 'sysadmin_save', legacy: 'sysadmin-js.save.v1' },
  sound: { key: 'sysadmin_sound', legacy: 'sysadmin-js.sound.v1' },
};

function slotOf(name) {
  const slot = SLOTS[name];
  if (!slot) throw new Error(`unknown slot "${name}"`);
  return slot;
}

/**
 * Key-value access to the two slots. Every method swallows storage errors (private mode, quota):
 * losing a save must never stop the game.
 *   store   - the platform store (batm.store) or null: then plain localStorage with the old keys
 *   storage - localStorage (injected in tests)
 */
export function createKV({ store = null, storage = globalThis.localStorage } = {}) {
  return {
    /** The saved text, or null. The platform copy wins; an old local save is the fallback. */
    read(name) {
      const { key, legacy } = slotOf(name);
      try {
        if (store) {
          const value = store.get(key, null);
          if (typeof value === 'string') return value;
        }
        return storage?.getItem(legacy) ?? null;
      } catch {
        return null;
      }
    },

    write(name, text) {
      const { key, legacy } = slotOf(name);
      try {
        if (store) store.set(key, text);
        else storage?.setItem(legacy, text);
      } catch { /* private mode etc. */ }
    },

    /** Removes the slot everywhere, the old key too, or a deleted save would come back. */
    remove(name) {
      const { key, legacy } = slotOf(name);
      try { store?.remove(key); } catch { /* ignore */ }
      try { storage?.removeItem(legacy); } catch { /* ignore */ }
    },
  };
}

let kv = createKV();

export const readSlot = (name) => kv.read(name);
export const writeSlot = (name, text) => kv.write(name, text);
export const removeSlot = (name) => kv.remove(name);

/**
 * Connects to the platform when the game runs inside batmGAMES. batm.js is loaded by its address
 * next to the game (docs/sysadmin/play/ -> docs/_platform/), not bundled: the platform owns it.
 * Anywhere else the import fails and the game goes on with plain localStorage.
 * Returns the batm SDK or null.
 */
export async function initPlatform({
  base = globalThis.document?.baseURI,
  importer = (url) => import(/* @vite-ignore */ url),
  leave = (url) => globalThis.location.assign(url),
} = {}) {
  try {
    const { default: batm } = await importer(new URL('../../_platform/batm.js', base).href);
    // the game is black, so Telegram's header and background are black too
    await batm.init({ headerColor: '#000000', backgroundColor: '#000000', slugs: ['sysadmin'] });
    kv = createKV({ store: batm.store });
    // Telegram's Back button leads to the catalogue (docs/sysadmin/play/ -> docs/), like in every
    // app on the platform; the game itself has no such button and Esc still closes its windows
    batm.back.show(() => {
      try { batm.store.flush(); } catch { /* ignore */ }
      leave(new URL('../../', base).href);
    });
    return batm;
  } catch (error) {
    console.info('sysadmin: running without batmGAMES', error?.message);
    return null;
  }
}

/** For tests: put the default (platform-less) access back. */
export function resetBridge() { kv = createKV(); }
