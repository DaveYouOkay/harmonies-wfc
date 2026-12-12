# Web build

This `web` branch of the fork runs the game in the browser (WebAssembly + WebGL2).
The original game is by the [harmonies-wfc](https://github.com/Onsraa/harmonies-wfc) team:
MrSebi06, triuyen, Onsraa and DaveYouOkay.

## Changes from the original

- Without `bevy_dylib` and `trace`; `bevy_spatial` without rayon (no threads in the browser build).
- Browser randomness (`getrandom`) and a clock that works in browsers.
- On the web only: island radius 18 instead of 100, camera starting above the island, no "Quit" button.
- Lighter images: WebP background, skybox and clouds, and recompressed tile textures.

## Build

```bash
rustup target add wasm32-unknown-unknown
cargo install wasm-bindgen-cli --version 0.2.130 --locked
./web/build.sh
python3 -m http.server -d dist/harmonie-wfc 8000
```

Pushing to `web` builds the game on GitHub Actions and publishes `harmonie-wfc-web.tar.gz` as a release.
