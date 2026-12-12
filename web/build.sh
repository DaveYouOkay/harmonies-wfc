#!/usr/bin/env bash
# Builds the game for the browser into dist/harmonie-wfc/.
# Needs Rust with the wasm32-unknown-unknown target and wasm-bindgen-cli 0.2.130
# (same version as in Cargo.toml). Uses wasm-opt (binaryen) when installed.
set -euo pipefail
cd "$(dirname "$0")/.."
OUT=dist/harmonie-wfc

cargo build --locked --profile wasm-release --target wasm32-unknown-unknown

rm -rf "$OUT" && mkdir -p "$OUT"
wasm-bindgen target/wasm32-unknown-unknown/wasm-release/WFC.wasm \
  --out-dir "$OUT" --out-name harmonies_wfc --target web --no-typescript \
  --remove-name-section --remove-producers-section
if command -v wasm-opt >/dev/null; then
  wasm-opt -Oz --all-features --strip-debug \
    -o "$OUT/opt.wasm" "$OUT/harmonies_wfc_bg.wasm"
  mv "$OUT/opt.wasm" "$OUT/harmonies_wfc_bg.wasm"
else
  echo "(wasm-opt not found: skipping, the file will be larger)"
fi

cp web/index.html "$OUT/"
cp -r assets "$OUT/assets"
# Not loaded by the game: README media (with the board game's box art) and an Alembic file.
rm -rf "$OUT/assets/gifs" "$OUT/assets/animation_fx"

echo "✓ $(du -sh "$OUT" | cut -f1) in $OUT"
echo "  wasm gzipped: $(gzip -9c "$OUT/harmonies_wfc_bg.wasm" | wc -c | numfmt --to=si)B"
