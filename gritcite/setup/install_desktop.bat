@echo off
setlocal
cd /d "%~dp0..\backend"
if not exist venv\Scripts\activate.bat ( echo [gritcite] backend venv missing, run gritcite.bat install & exit /b 1 )
call venv\Scripts\activate.bat
pip install pyinstaller || exit /b 1
where cargo >nul 2>nul || ( echo [gritcite] Rust is not installed, get it from https://rustup.rs then rerun gritcite.bat install-desktop & exit /b 1 )
if not exist ..\frontend\node_modules\.bin\tauri.cmd ( pushd ..\frontend & call npm install & popd )
if not exist ..\frontend\node_modules\.bin\tauri.cmd ( echo [gritcite] error: the Tauri CLI is not in frontend\node_modules; @tauri-apps/cli belongs in frontend\package.json devDependencies & exit /b 1 )
echo [gritcite] desktop toolchain ready
