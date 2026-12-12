@echo off
cd /d "%~dp0"
npm install
where cargo >nul 2>nul || (echo gritaudio needs Rust to build its audio core: install it from https://rustup.rs, then run this again. & exit /b 1)
rustup target add wasm32-unknown-unknown >nul 2>nul
cargo build --release --locked --target wasm32-unknown-unknown --lib --manifest-path ..\native\gritaudio-dsp\Cargo.toml || exit /b 1
if not exist public\core mkdir public\core
copy /y ..\native\gritaudio-dsp\target\wasm32-unknown-unknown\release\gritaudio_dsp.wasm public\core\gritaudio_dsp.wasm >nul
