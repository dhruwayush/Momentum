#!/usr/bin/env bash
# Builds the web version of the app into public/app. Run it after changing the
# app, then commit the result: Vercel serves the files as they are.
set -euo pipefail
cd "$(dirname "$0")/.."

flutter build web --release --base-href /app/ --no-web-resources-cdn --no-source-maps --no-wasm-dry-run

out=website/public/app
rm -rf "$out"
cp -r build/web "$out"
cd "$out"

# Only the "full" CanvasKit is used (see web/flutter_bootstrap.js).
rm -rf canvaskit/chromium canvaskit/skwasm* canvaskit/wimp* canvaskit/experimental* canvaskit/*.symbols
rm -f flutter.js flutter_service_worker.js .last_build_id

files=$(find . -type f ! -name sw.js ! -name NOTICES | sed 's|^\./||' | LC_ALL=C sort)
version=$(echo "$files" | xargs sha256sum | sha256sum | cut -c1-12)
list=$(echo "$files" | sed "s/.*/'&'/" | paste -sd, -)
sed -i "s|{{version}}|$version|; s|'{{files}}'|$list|" sw.js
echo "Built $out, version $version, $(du -sh . | cut -f1)"
