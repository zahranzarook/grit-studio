@echo off
setlocal
cd /d "%~dp0..\native"
where cargo >nul 2>nul || (echo [gritsite] Rust is missing; install Rust stable from rustup.rs & exit /b 1)
if exist Cargo.lock (
  cargo build --release --locked -p gritsite-core
) else (
  cargo build --release -p gritsite-core
)
exit /b %errorlevel%
