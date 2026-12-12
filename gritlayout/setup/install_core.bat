@echo off
setlocal
cd /d "%~dp0..\native"
where cargo >nul 2>nul || ( echo [gritlayout] the layout core needs Rust: install it from https://rustup.rs and rerun gritlayout.bat install-core & exit /b 1 )
echo [gritlayout] building gritlayout-core (the first build compiles the layout engine: a few minutes)
set "RUSTFLAGS=%RUSTFLAGS% -C target-feature=+crt-static"
cargo build --release -p gritlayout-core || exit /b 1
echo [gritlayout] layout core ready: native\target\release\gritlayout-core.exe
