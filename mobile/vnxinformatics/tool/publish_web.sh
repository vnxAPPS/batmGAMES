#!/usr/bin/env bash
# Builds vnxINFORMATICS for the web and publishes it to batmGAMES:
#   docs/vnxinformatics/play/  →  https://vnxapps.github.io/batmGAMES/vnxinformatics/play/
#
# Only what the game loads is published: one CanvasKit build (canvaskit.js
# + canvaskit.wasm, see web/flutter_bootstrap.js), no debug symbols, no
# skwasm/wimp variants, no service worker. About 11 MB on disk, ~3.5 MB
# over the wire with GitHub Pages compression.
#
#   tool/publish_web.sh            build and publish
#   tool/publish_web.sh --no-build publish the existing build/web
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT="$(git rev-parse --show-toplevel)"
DEST="$ROOT/docs/vnxinformatics/play"
BASE="/batmGAMES/vnxinformatics/play/"

if [[ "${1:-}" != "--no-build" ]]; then
  version=$(sed -nE 's/^version: ([0-9.]+)\+.*/\1/p' pubspec.yaml)
  flutter build web --release --base-href "$BASE" --no-web-resources-cdn \
    --pwa-strategy=none --no-wasm-dry-run --dart-define=VNX_VERSION="$version"
fi

SRC=build/web
test -f "$SRC/main.dart.js" || { echo "no build at $SRC" >&2; exit 1; }
grep -q "<base href=\"$BASE\">" "$SRC/index.html" || { echo "build has the wrong base href" >&2; exit 1; }

rm -rf "$DEST"
mkdir -p "$DEST/canvaskit"
cp "$SRC"/{index.html,flutter_bootstrap.js,main.dart.js,manifest.json,favicon.png,version.json} "$DEST/"
cp -r "$SRC/icons" "$SRC/assets" "$DEST/"
cp "$SRC/canvaskit/canvaskit.js" "$SRC/canvaskit/canvaskit.wasm" "$DEST/canvaskit/"

# flutter build lists the wasm hashes in a random order; sort them so an
# unchanged build gives an unchanged file (and CI makes no empty commits).
python3 - "$DEST/flutter_bootstrap.js" <<'PY'
import json, re, sys
path = sys.argv[1]
text = open(path, encoding="utf-8").read()
def norm(m):
    return "_flutter.buildConfig = " + json.dumps(json.loads(m.group(1)), sort_keys=True, separators=(",", ":")) + ";"
text, n = re.subn(r"_flutter\.buildConfig = (\{.*?\});", norm, text, count=1)
if n != 1:
    sys.exit("buildConfig not found in flutter_bootstrap.js")
open(path, "w", encoding="utf-8").write(text)
PY
echo "published to ${DEST#"$ROOT"/}:"
du -sh "$DEST"
