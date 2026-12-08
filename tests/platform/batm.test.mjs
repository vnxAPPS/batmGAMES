import { test, describe, beforeEach, afterEach } from 'node:test';
import assert from 'node:assert/strict';

import { MemoryStorage, fakeTelegram, installBrowser, tick } from './helpers.mjs';

const sdkModule = await import('../../docs/_platform/batm.js');
const {
  _createSdk, _setClock, detectLang, translate, isCloudKey, mergeEntry,
  migrateLegacy, safeArea, CLOUD_VALUE_MAX,
} = sdkModule;

let browser;
let clock;

beforeEach(() => {
  clock = 1_000;
  _setClock(() => clock);
});

afterEach(() => browser?.restore());

describe('language', () => {
  test('Telegram language wins over the browser', () => {
    const { tg } = fakeTelegram({ user: { id: 1, language_code: 'en' } });
    browser = installBrowser({ tg, language: 'ru-RU' });
    assert.equal(detectLang(), 'en');
  });

  test('outside Telegram the browser language decides', () => {
    browser = installBrowser({ language: 'ru-RU' });
    assert.equal(detectLang(), 'ru');
    browser.restore();
    browser = installBrowser({ language: 'de-DE' });
    assert.equal(detectLang(), 'en');
  });

  test('translate picks the language, then Russian, then anything', () => {
    assert.equal(translate({ ru: 'Да', en: 'Yes' }, 'en'), 'Yes');
    assert.equal(translate({ ru: 'Да' }, 'en'), 'Да');
    assert.equal(translate({ de: 'Ja' }, 'en'), 'Ja');
    assert.equal(translate('plain', 'en'), 'plain');
    assert.equal(translate(null, 'en'), '');
  });
});

describe('store', () => {
  test('outside Telegram values live in localStorage only', async () => {
    browser = installBrowser();
    const sdk = _createSdk();
    await sdk.init();
    sdk.store.set('progress', { solved: 3 });
    assert.deepEqual(sdk.store.get('progress'), { solved: 3 });
    assert.ok(browser.storage.getItem('batm:progress').includes('"solved":3'));
    assert.equal(sdk.store.get('missing', 7), 7);
    sdk.store.remove('progress');
    assert.equal(sdk.store.get('progress'), null);
  });

  test('inside Telegram writes reach CloudStorage after a short delay', async () => {
    const fake = fakeTelegram();
    browser = installBrowser({ tg: fake.tg });
    const sdk = _createSdk();
    await sdk.init();
    sdk.store.set('progress', { solved: 5 });
    sdk.store.flush();
    await tick(5);
    assert.ok(fake.cloudMap.get('progress').includes('"solved":5'));
  });

  test('a newer cloud value replaces the local one and notifies', async () => {
    const fake = fakeTelegram({
      cloud: { progress: JSON.stringify({ v: { solved: 9 }, t: 5_000 }) },
    });
    const storage = new MemoryStorage({
      'batm:progress': JSON.stringify({ v: { solved: 2 }, t: 2_000 }),
    });
    browser = installBrowser({ tg: fake.tg, storage });
    const sdk = _createSdk();
    const seen = [];
    sdk.store.onChange((keys) => seen.push(...keys));
    await sdk.init();
    assert.deepEqual(sdk.store.get('progress'), { solved: 9 });
    assert.deepEqual(seen, ['progress']);
  });

  test('a newer local value goes up to the cloud', async () => {
    const fake = fakeTelegram({
      cloud: { progress: JSON.stringify({ v: { solved: 1 }, t: 1_000 }) },
    });
    const storage = new MemoryStorage({
      'batm:progress': JSON.stringify({ v: { solved: 4 }, t: 9_000 }),
      'batm:fresh': JSON.stringify({ v: 'only here', t: 9_000 }),
    });
    browser = installBrowser({ tg: fake.tg, storage });
    const sdk = _createSdk();
    await sdk.init();
    sdk.store.flush();
    await tick(5);
    assert.ok(fake.cloudMap.get('progress').includes('"solved":4'));
    assert.ok(fake.cloudMap.get('fresh').includes('only here'));
  });

  test('values too large for the cloud stay local', async () => {
    const fake = fakeTelegram();
    browser = installBrowser({ tg: fake.tg });
    const sdk = _createSdk();
    await sdk.init();
    sdk.store.set('big', 'x'.repeat(CLOUD_VALUE_MAX + 10));
    sdk.store.flush();
    await tick(5);
    assert.equal(fake.cloudMap.has('big'), false);
    assert.equal(sdk.store.get('big').length, CLOUD_VALUE_MAX + 10);
  });

  test('keys the cloud rejects are never sent', async () => {
    const fake = fakeTelegram();
    browser = installBrowser({ tg: fake.tg });
    const sdk = _createSdk();
    await sdk.init();
    sdk.store.set('bad key!', 1);
    sdk.store.flush();
    await tick(5);
    assert.equal(fake.cloudMap.size, 0);
    assert.equal(isCloudKey('bad key!'), false);
    assert.equal(isCloudKey('rec_2048'), true);
  });

  test('an old Telegram without CloudStorage still works locally', async () => {
    const fake = fakeTelegram({ version: '6.0' });
    browser = installBrowser({ tg: fake.tg });
    const sdk = _createSdk();
    await sdk.init();
    sdk.store.set('k', 1);
    sdk.store.flush();
    await tick(5);
    assert.equal(fake.cloudMap.size, 0);
    assert.equal(sdk.store.get('k'), 1);
  });
});

describe('records', () => {
  test('only a better score is saved', async () => {
    browser = installBrowser();
    const sdk = _createSdk();
    await sdk.init();
    assert.equal(sdk.records.save('runner', 100), true);
    assert.equal(sdk.records.save('runner', 50), false);
    assert.equal(sdk.records.save('runner', 100), false);
    assert.equal(sdk.records.save('runner', 150, { level: 3 }), true);
    assert.equal(sdk.records.get('runner').score, 150);
    assert.deepEqual(sdk.records.get('runner').meta, { level: 3 });
    assert.equal(sdk.records.save('runner', 'abc'), false);
    assert.deepEqual(Object.keys(sdk.records.all()), ['runner']);
  });

  test('bad slugs are refused', async () => {
    browser = installBrowser();
    const sdk = _createSdk();
    assert.throws(() => sdk.records.save('../evil', 1));
    assert.throws(() => sdk.records.get('Space Invaders'));
  });

  test('the higher score wins a cloud merge even when it is older', () => {
    const local = { v: { score: 10 }, t: 9_000 };
    const remote = { v: { score: 30 }, t: 1_000 };
    assert.equal(mergeEntry('rec_snake', local, remote), remote);
    assert.equal(mergeEntry('rec_snake', remote, local), remote);
    assert.equal(mergeEntry('progress', local, remote), local);
    assert.equal(mergeEntry('progress', null, remote), remote);
    assert.equal(mergeEntry('progress', local, null), local);
  });
});

describe('migration from SDK v2/v3', () => {
  test('old records, bests and the character move once', () => {
    const storage = new MemoryStorage({
      batm_character: JSON.stringify({ name: 'Rex', torso_color: '#123456' }),
      record_runner_42: JSON.stringify({ score: 120 }),
      batm_record_runner_42: JSON.stringify({ score: 90 }),
      snake_best: '33',
      batmGAMES_2048_best: '2048',
      unrelated: 'x',
    });
    browser = installBrowser({ storage });
    const sdk = _createSdk();
    const moved = migrateLegacy(sdk.store, sdk.records, ['runner', 'snake', '2048']);
    assert.equal(moved, 4);
    assert.equal(sdk.character.get().name, 'Rex');
    assert.equal(sdk.records.get('runner').score, 120);
    assert.equal(sdk.records.get('snake').score, 33);
    assert.equal(sdk.records.get('2048').score, 2048);
    assert.equal(migrateLegacy(sdk.store, sdk.records, []), 0, 'runs only once');
    // Old keys stay, in case an old page still reads them.
    assert.ok(storage.getItem('record_runner_42'));
  });
});

describe('Telegram integration', () => {
  test('init readies, expands, locks swipes and sets colours', async () => {
    const fake = fakeTelegram();
    browser = installBrowser({ tg: fake.tg });
    const sdk = _createSdk();
    await sdk.init({ headerColor: '#05070c', backgroundColor: '#05070c' });
    for (const call of ['ready', 'expand', 'disableVerticalSwipes', 'header:#05070c', 'background:#05070c']) {
      assert.ok(fake.calls.includes(call), call);
    }
    assert.equal(browser.window.document.documentElement.dataset.batmTelegram, '1');
    assert.equal(browser.style.vars['--batm-safe-top'], '64px');
    assert.equal(browser.style.vars['--batm-vh'], '700px');
  });

  test('a scrolling page gives the swipe-to-close gesture back', async () => {
    const fake = fakeTelegram();
    browser = installBrowser({ tg: fake.tg });
    const sdk = _createSdk();
    await sdk.init({ lockSwipes: false });
    assert.ok(fake.calls.includes('enableVerticalSwipes'));
    assert.ok(!fake.calls.includes('disableVerticalSwipes'));
  });

  test('older clients skip what they do not support', async () => {
    const fake = fakeTelegram({ version: '6.0' });
    browser = installBrowser({ tg: fake.tg });
    const sdk = _createSdk();
    await sdk.init({ headerColor: '#000' });
    assert.ok(!fake.calls.includes('disableVerticalSwipes'));
    assert.ok(!fake.calls.includes('header:#000'));
  });

  test('the Telegram script loaded in a plain browser is not Telegram', async () => {
    const fake = fakeTelegram({ platform: 'unknown' });
    browser = installBrowser({ tg: fake.tg });
    const sdk = _createSdk();
    await sdk.init();
    assert.equal(sdk.inTelegram, false);
    assert.ok(!fake.calls.includes('ready'));
    sdk.haptic('light');
    assert.ok(!fake.calls.some((c) => c.startsWith('impact')));
  });

  test('haptics map to the right Telegram calls', () => {
    const fake = fakeTelegram();
    browser = installBrowser({ tg: fake.tg });
    const sdk = _createSdk();
    sdk.haptic('medium');
    sdk.haptic('success');
    sdk.haptic('selection');
    assert.deepEqual(fake.calls, ['impact:medium', 'notify:success', 'selection']);
  });

  test('the back button runs the latest handler only', () => {
    const fake = fakeTelegram();
    browser = installBrowser({ tg: fake.tg });
    const sdk = _createSdk();
    let a = 0; let b = 0;
    sdk.back.show(() => a++);
    sdk.back.show(() => b++);
    fake.tg.BackButton.tap();
    assert.equal(a, 0);
    assert.equal(b, 1);
    sdk.back.hide();
    assert.equal(fake.tg.BackButton.visible, false);
    fake.tg.BackButton.tap();
    assert.equal(b, 1);
  });

  test('safe areas add the device and Telegram insets', () => {
    const fake = fakeTelegram();
    browser = installBrowser({ tg: fake.tg });
    assert.deepEqual(safeArea(), { top: 64, right: 0, bottom: 16, left: 0 });
  });

  test('user falls back to a guest outside Telegram', () => {
    browser = installBrowser({ language: 'en-US' });
    const sdk = _createSdk();
    assert.deepEqual(sdk.user(), {
      id: 0, username: 'guest', first_name: 'Player', language_code: 'en',
    });
  });

  test('links open through Telegram when inside it', () => {
    const fake = fakeTelegram();
    browser = installBrowser({ tg: fake.tg });
    const sdk = _createSdk();
    sdk.openLink('https://example.com');
    sdk.openTelegramLink('https://t.me/batmGAMES_bot');
    sdk.close();
    assert.deepEqual(fake.calls, [
      'openLink:https://example.com',
      'openTelegramLink:https://t.me/batmGAMES_bot',
      'close',
    ]);
  });

  test('close goes back in a plain browser', () => {
    browser = installBrowser();
    const sdk = _createSdk();
    sdk.close();
    assert.equal(browser.window.wentBack, true);
  });
});
