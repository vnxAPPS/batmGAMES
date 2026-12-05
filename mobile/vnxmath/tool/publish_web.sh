#!/usr/bin/env bash
# Builds vnxMATH for the web and publishes it to batmGAMES:
#   docs/vnxmath/play/  →  https://vnxapps.github.io/batmGAMES/vnxmath/play/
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
DEST="$ROOT/docs/vnxmath/play"
BASE="/batmGAMES/vnxmath/play/"

if [[ "${1:-}" != "--no-build" ]]; then
  flutter build web --release --base-href "$BASE" --no-web-resources-cdn \
    --pwa-strategy=none --no-wasm-dry-run
fi

SRC=build/web
test -f "$SRC/main.dart.js" || { echo "no build at $SRC" >&2; exit 1; }
grep -q "<base href=\"$BASE\">" "$SRC/index.html" || { echo "build has the wrong base href" >&2; exit 1; }

rm -rf "$DEST"
mkdir -p "$DEST/canvaskit"
cp "$SRC"/{index.html,flutter_bootstrap.js,main.dart.js,manifest.json,favicon.png,version.json} "$DEST/"
cp -r "$SRC/icons" "$SRC/assets" "$DEST/"
cp "$SRC/canvaskit/canvaskit.js" "$SRC/canvaskit/canvaskit.wasm" "$DEST/canvaskit/"
echo "published to ${DEST#"$ROOT"/}:"
du -sh "$DEST"
