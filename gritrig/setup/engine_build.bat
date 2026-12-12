@echo off
setlocal
cd /d "%~dp0..\native"
where cargo >nul 2>nul || ( echo [gritrig] Rust is not installed, get it from https://rustup.rs & exit /b 1 )
if not exist ..\backend\venv\Scripts\activate.bat ( echo [gritrig] backend venv is missing, run gritrig install first & exit /b 1 )
call ..\backend\venv\Scripts\activate.bat
where maturin >nul 2>nul || pip install maturin==1.16.0 || exit /b 1
cargo build --workspace --release --exclude frg-py || exit /b 1
pushd crates\frg-py
set "CARGO_TARGET_DIR=%~dp0..\native\target"
maturin develop --release || ( set "CARGO_TARGET_DIR=" & popd & exit /b 1 )
set "CARGO_TARGET_DIR="
popd
python -c "import frg_engine; print('[gritrig] python engine module', frg_engine.version())"
