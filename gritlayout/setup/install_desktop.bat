@echo off
setlocal
set "ROOT=%~dp0.."
if not exist "%ROOT%\backend\venv\Scripts\activate.bat" ( echo [gritlayout] engine venv missing, run gritlayout.bat install & exit /b 1 )
call "%ROOT%\backend\venv\Scripts\activate.bat"
pip install -r "%ROOT%\backend\requirements_desktop.txt" || exit /b 1
where cargo >nul 2>nul || ( echo [gritlayout] Rust is not installed. Install it from https://rustup.rs then rerun gritlayout.bat install-desktop & exit /b 1 )
if not exist "%ROOT%\frontend\node_modules\.bin\tauri.cmd" ( cd /d "%ROOT%\frontend" && call npm install )
echo [gritlayout] desktop toolchain ready
