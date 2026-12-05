// Every local link and script on the site points at a file that exists.
// Runs without a browser: it reads the HTML and the JS imports.

import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync, readdirSync, existsSync, statSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { join, dirname, relative, extname } from 'node:path';

const DOCS = fileURLToPath(new URL('../../docs/', import.meta.url));
// Flutter output is checked by its own build; its index uses $FLUTTER_BASE_HREF.
const SKIP_DIRS = new Set(['vnxmath/play']);

function walk(dir, out = []) {
  for (const name of readdirSync(dir)) {
    const full = join(dir, name);
    const rel = relative(DOCS, full);
    if (SKIP_DIRS.has(rel)) continue;
    if (statSync(full).isDirectory()) walk(full, out);
    else out.push(full);
  }
  return out;
}

const files = walk(DOCS);
const html = files.filter((f) => extname(f) === '.html');
const scripts = files.filter((f) => ['.js', '.mjs'].includes(extname(f)));

function isLocal(url) {
  return url && !/^(?:[a-z]+:|\/\/|#|data:|mailto:|tg:|javascript:)/i.test(url) && !url.includes('${');
}

function resolveLocal(from, url) {
  const clean = url.split('#')[0].split('?')[0];
  if (!clean) return null;
  let target = clean.startsWith('/')
    ? join(DOCS, clean.replace(/^\/batmGAMES\//, ''))
    : join(dirname(from), clean);
  if (existsSync(target) && statSync(target).isDirectory()) target = join(target, 'index.html');
  return target;
}

for (const file of html) {
  const rel = relative(DOCS, file);
  test(`${rel}: local links resolve`, () => {
    const source = readFileSync(file, 'utf8');
    const missing = [];
    for (const m of source.matchAll(/\b(?:href|src)\s*=\s*["']([^"']+)["']/g)) {
      const url = m[1];
      if (!isLocal(url)) continue;
      const target = resolveLocal(file, url);
      if (target && !existsSync(target)) missing.push(url);
    }
    // import ... from '...'; and import('...') in inline module scripts.
    for (const m of source.matchAll(/\bimport\s*(?:[^'"()]*?from\s*)?\(?\s*["'](\.{1,2}\/[^"']+)["']/g)) {
      const target = resolveLocal(file, m[1]);
      if (!existsSync(target)) missing.push(m[1]);
    }
    // location.replace('...') / location.href = '...' in redirects.
    for (const m of source.matchAll(/location\.(?:replace\(|href\s*=\s*)\s*["'](\.{1,2}\/[^"']*)["']/g)) {
      const target = resolveLocal(file, m[1]);
      if (target && !existsSync(target)) missing.push(m[1]);
    }
    assert.deepEqual(missing, [], `${rel} points at missing files`);
  });
}

test('static JS imports resolve', () => {
  const missing = [];
  for (const file of scripts) {
    const source = readFileSync(file, 'utf8');
    for (const m of source.matchAll(/^\s*import\s+[^'"]*?from\s+["'](\.{1,2}\/[^"']+)["']/gm)) {
      if (!existsSync(join(dirname(file), m[1]))) missing.push(`${relative(DOCS, file)} → ${m[1]}`);
    }
  }
  assert.deepEqual(missing, []);
});

test('no page still writes the v3 storage keys directly', () => {
  const offenders = [];
  for (const file of [...html, ...scripts]) {
    const rel = relative(DOCS, file);
    if (rel === '_platform/batm.js') continue; // the migration reads them
    const source = readFileSync(file, 'utf8');
    if (/localStorage\.setItem\(\s*['"`](?:batm_character|record_|batm_record_)/.test(source)) offenders.push(rel);
  }
  assert.deepEqual(offenders, []);
});
