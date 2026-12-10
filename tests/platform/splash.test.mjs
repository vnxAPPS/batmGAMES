import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, existsSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { join } from 'node:path';

const ROOT = fileURLToPath(new URL('../../', import.meta.url));
const read = (...parts) => readFileSync(join(ROOT, ...parts));
const text = (...parts) => read(...parts).toString('utf8');

// Приложения Flutter, у которых есть веб-сборка внутри платформы.
const APPS = ['vnxmath', 'vnxlogic'];

describe('заставка веб-приложений: логотип игры, а не символ', () => {
  for (const app of APPS) {
    const source = text('mobile', app, 'web', 'index.html');
    const published = text('docs', app, 'play', 'index.html');

    test(`${app}: на заставке настоящий логотип`, () => {
      for (const [where, html] of [['исходник', source], ['публикация', published]]) {
        assert.match(
          html,
          /<div class="mark"><img src="icons\/Icon-192\.png"[^>]*><\/div>/,
          `${app} (${where}): заставка без логотипа`,
        );
        // Старые заглушки — символ в рамке.
        assert.ok(!/class="mark">[∑◇]/.test(html), `${app} (${where}): остался символ вместо логотипа`);
      }
    });

    test(`${app}: иконка заставки — тот же логотип, что в каталоге и магазине`, () => {
      const catalogue = read('docs', app, 'logo.png');
      for (const path of [
        ['docs', app, 'play', 'icons', 'Icon-512.png'],
        ['mobile', app, 'web', 'icons', 'Icon-512.png'],
        ['mobile', app, 'store', 'icon-512.png'],
      ]) {
        assert.ok(existsSync(join(ROOT, ...path)), `нет ${path.join('/')}`);
        assert.ok(read(...path).equals(catalogue), `${path.join('/')} — не логотип игры`);
      }
      assert.ok(existsSync(join(ROOT, 'docs', app, 'play', 'icons', 'Icon-192.png')), 'нет Icon-192.png');
    });

    test(`${app}: публикация отличается от исходника только адресом base`, () => {
      // CI пересобирает docs/<app>/play из mobile/<app>/web/index.html: правка
      // только в одном месте исчезла бы со следующей сборкой.
      const normalise = (html) => html
        .replace(/<base href="[^"]*">/, '<base>')
        .replace(/<!-- Replaced by flutter build[^>]*-->\s*/, '');
      assert.equal(normalise(published), normalise(source));
    });
  }
});

describe('широкое окно: раскладка не разъезжается', () => {
  // Flutter здесь не собрать, поэтому проверяем, что приём на месте во всех трёх
  // экранах с раскладкой «слева — название, справа — кнопки».
  const SCREENS = [
    ['vnxmath', 'home_screen.dart'],
    ['vnxlogic', 'home_screen.dart'],
    ['vnxmath', 'puzzle_screen.dart'],
  ];
  for (const [app, file] of SCREENS) {
    test(`${app}/${file}: ширина пары ограничена и она стоит по центру`, () => {
      const dart = text('mobile', app, 'lib', 'screens', file);
      const at = dart.indexOf('c.maxWidth > c.maxHeight * 1.2');
      assert.ok(at > 0, 'нет горизонтальной раскладки');
      const branch = dart.slice(at, at + 900);
      assert.match(branch, /Center\(\s*child: ConstrainedBox\(\s*constraints: const BoxConstraints\(maxWidth: 960\)/);
    });
  }
});
