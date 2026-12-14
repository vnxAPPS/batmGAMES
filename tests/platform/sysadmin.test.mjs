import { afterEach, describe, test } from 'node:test';
import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import { existsSync, readFileSync, readdirSync, statSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { validateCatalog } from '../../docs/_platform/catalog.js';
import {
  SLOTS, createKV, initPlatform, readSlot, removeSlot, resetBridge, writeSlot,
} from '../../games/sysadmin/src/game/batm-bridge.js';

const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..', '..');
const DOCS = join(ROOT, 'docs');
const GAME = join(ROOT, 'games', 'sysadmin');
const catalog = JSON.parse(readFileSync(join(DOCS, 'games.json'), 'utf8'));
const entry = catalog.games.find((g) => g.slug === 'sysadmin');

function fakeStorage(initial = {}) {
  const map = new Map(Object.entries(initial));
  return {
    getItem: (k) => (map.has(k) ? map.get(k) : null),
    setItem: (k, v) => { map.set(k, String(v)); },
    removeItem: (k) => { map.delete(k); },
    map,
  };
}

/** Минимальное подобие batm.store: значения хранятся как есть. */
function fakeStore() {
  const map = new Map();
  return {
    get: (k, def = null) => (map.has(k) ? map.get(k) : def),
    set: (k, v) => { map.set(k, v); return v; },
    remove: (k) => { map.delete(k); },
    map,
  };
}

describe('sysadmin: каталог', () => {
  test('запись есть, корректна, каталог целиком проходит проверку', () => {
    assert.ok(entry, 'в games.json нет sysadmin');
    assert.deepEqual(validateCatalog(catalog), []);
    assert.equal(entry.type, 'app');
    assert.equal(entry.status, 'live');
    assert.equal(entry.url, 'sysadmin/play/');
  });

  test('описание честно говорит про клавиатуру', () => {
    assert.match(entry.description.ru, /клавиатур/i);
    assert.match(entry.description.en, /keyboard/i);
  });

  test('иконка лежит рядом с папкой сборки, а не внутри неё', () => {
    assert.equal(entry.icon, 'sysadmin/logo.png');
    assert.ok(existsSync(join(DOCS, entry.icon)));
    const png = readFileSync(join(DOCS, entry.icon));
    assert.equal(png.subarray(1, 4).toString(), 'PNG');
  });
});

describe('sysadmin: мост к платформе', () => {
  afterEach(() => resetBridge());

  test('ключи платформы допустимы для Telegram CloudStorage', () => {
    for (const { key } of Object.values(SLOTS)) assert.match(key, /^[A-Za-z0-9_-]{1,128}$/);
  });

  test('без платформы: тот же localStorage с прежними ключами', () => {
    const storage = fakeStorage();
    const kv = createKV({ storage });
    kv.write('save', '{"v":1}');
    assert.equal(storage.map.get('sysadmin-js.save.v1'), '{"v":1}');
    assert.equal(kv.read('save'), '{"v":1}');
    kv.remove('save');
    assert.equal(kv.read('save'), null);
  });

  test('на платформе: пишет в batm.store, не трогая старые ключи', () => {
    const storage = fakeStorage();
    const store = fakeStore();
    const kv = createKV({ store, storage });
    kv.write('sound', '{"x":40,"on":true}');
    assert.equal(store.map.get('sysadmin_sound'), '{"x":40,"on":true}');
    assert.equal(storage.map.size, 0);
    assert.equal(kv.read('sound'), '{"x":40,"on":true}');
  });

  test('старое сохранение отдельного порта подхватывается, платформенное важнее', () => {
    const storage = fakeStorage({ 'sysadmin-js.save.v1': '{"old":true}' });
    const store = fakeStore();
    const kv = createKV({ store, storage });
    assert.equal(kv.read('save'), '{"old":true}');
    kv.write('save', '{"new":true}');
    assert.equal(kv.read('save'), '{"new":true}');
  });

  test('удаление стирает и платформенную, и старую копию: сохранение не оживает', () => {
    const storage = fakeStorage({ 'sysadmin-js.save.v1': '{"old":true}' });
    const store = fakeStore();
    const kv = createKV({ store, storage });
    kv.write('save', '{"new":true}');
    kv.remove('save');
    assert.equal(kv.read('save'), null);
    assert.equal(store.map.size, 0);
    assert.equal(storage.map.size, 0);
  });

  test('сбои хранилища не роняют игру', () => {
    const broken = {
      getItem() { throw new Error('denied'); },
      setItem() { throw new Error('quota'); },
      removeItem() { throw new Error('denied'); },
    };
    const kv = createKV({ storage: broken });
    assert.equal(kv.read('save'), null);
    assert.doesNotThrow(() => kv.write('save', 'x'));
    assert.doesNotThrow(() => kv.remove('save'));
    const store = { get() { throw new Error('x'); }, set() { throw new Error('x'); }, remove() { throw new Error('x'); } };
    const kv2 = createKV({ store, storage: fakeStorage() });
    assert.equal(kv2.read('save'), null);
    assert.doesNotThrow(() => kv2.write('save', 'x'));
    assert.doesNotThrow(() => kv2.remove('save'));
  });

  test('неизвестный слот — ошибка программиста, а не тихая запись', () => {
    assert.throws(() => createKV({ storage: fakeStorage() }).read('nope'), /unknown slot/);
  });

  test('initPlatform: подключает batm, красит шапку в чёрный и переключает хранение', async () => {
    const store = fakeStore();
    const calls = [];
    let onBack = null;
    let flushed = 0;
    store.flush = () => { flushed += 1; };
    const batm = {
      store,
      init: async (options) => { calls.push(options); },
      back: { show: (handler) => { onBack = handler; } },
    };
    let asked = null;
    let left = null;
    const result = await initPlatform({
      base: 'https://vnxapps.github.io/batmGAMES/sysadmin/play/',
      importer: async (url) => { asked = url; return { default: batm }; },
      leave: (url) => { left = url; },
    });
    assert.equal(result, batm);
    assert.equal(asked, 'https://vnxapps.github.io/batmGAMES/_platform/batm.js');
    assert.deepEqual(calls, [{ headerColor: '#000000', backgroundColor: '#000000', slugs: ['sysadmin'] }]);
    writeSlot('save', 'S');
    assert.equal(store.map.get('sysadmin_save'), 'S');
    assert.equal(readSlot('save'), 'S');
    removeSlot('save');
    assert.equal(readSlot('save'), null);

    // Кнопка «назад» Telegram ведёт в каталог и перед уходом отправляет сохранения.
    assert.equal(typeof onBack, 'function');
    onBack();
    assert.equal(flushed, 1);
    assert.equal(left, 'https://vnxapps.github.io/batmGAMES/');
  });

  test('initPlatform: вне платформы тихо возвращает null', async () => {
    const log = console.info;
    console.info = () => {};
    try {
      const result = await initPlatform({
        base: 'http://localhost:5178/',
        importer: async () => { throw new Error('404'); },
      });
      assert.equal(result, null);
    } finally { console.info = log; }
  });
});

describe('sysadmin: исходники и сборка', () => {
  test('порт взят целиком, лицензионные пометки на месте', () => {
    for (const file of ['package.json', 'package-lock.json', 'vite.config.js', 'index.html',
      'UPSTREAM.md', 'NOTICE.md', 'src/main.js', 'src/runtime/player.js', 'src/generated/classes.js']) {
      assert.ok(existsSync(join(GAME, file)), `нет ${file}`);
    }
    const notice = readFileSync(join(GAME, 'NOTICE.md'), 'utf8');
    assert.match(notice, /fa075c1d6d686d94e90a460d0bfce5d2b45aa93a/);
    assert.match(notice, /Ксан/);
    assert.match(notice, /TimurSeyidov/);
    assert.ok(!existsSync(join(GAME, 'wrangler.jsonc')), 'конфиг Cloudflare не нужен');
  });

  test('игровые файлы не отброшены .gitignore (в папках data/ лежит movie.json.z)', () => {
    const check = (file) => {
      try {
        execFileSync('git', ['check-ignore', '-q', file], { cwd: ROOT, stdio: 'ignore' });
        return true; // код 0 — файл игнорируется
      } catch { return false; }
    };
    for (const file of ['games/sysadmin/public/data/movie.json.z', 'docs/sysadmin/play/data/movie.json.z']) {
      assert.equal(check(file), false, `${file} игнорируется git`);
    }
    assert.equal(check('games/sysadmin/node_modules/x.js'), true);
    assert.equal(check('games/sysadmin/dist/index.html'), true);
  });

  test('собранная игра: относительные пути, ресурсы на месте, batm.js не вшит', () => {
    const play = join(DOCS, 'sysadmin', 'play');
    const html = readFileSync(join(play, 'index.html'), 'utf8');
    assert.doesNotMatch(html, /(?:src|href)="\//, 'абсолютный путь сломает игру под /batmGAMES/');
    for (const file of ['data/movie.json.z', 'assets/shapes.pack', 'assets/images.bin']) {
      assert.ok(existsSync(join(play, file)), `нет ${file}`);
      assert.ok(statSync(join(play, file)).size > 10_000, `${file} пуст`);
    }
    assert.ok(existsSync(join(play, 'assets', 'sounds')));
    assert.ok(readdirSync(join(play, 'assets', 'video')).length > 0);

    const bundle = readdirSync(join(play, 'assets')).find((f) => /^index-.*\.js$/.test(f));
    const js = readFileSync(join(play, 'assets', bundle), 'utf8');
    assert.match(js, /_platform\/batm\.js/, 'мост должен искать batm.js рядом с игрой');
    assert.doesNotMatch(js, /createRecords|CloudStorage/, 'SDK платформы не должен попасть в бандл игры');
    assert.match(html, /Ксан/, 'упоминание авторов оригинала сохранено');
  });
});
