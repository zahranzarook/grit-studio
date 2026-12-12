@echo off
setlocal
cd /d "%~dp0..\backend"
if not exist venv\Scripts\activate.bat ( echo [grittailor] backend venv missing, run grittailor.bat install & exit /b 1 )
call venv\Scripts\activate.bat
pip install -r requirements_desktop.txt || exit /b 1
where cargo >nul 2>nul || ( echo [grittailor] Rust is not installed, get it from https://rustup.rs & exit /b 1 )
if not exist ..\frontend\node_modules\.bin\tauri.cmd ( pushd ..\frontend & if exist package-lock.json ( call npm ci ) else ( call npm install ) & popd )
if not exist ..\frontend\node_modules\.bin\tauri.cmd ( echo [grittailor] the Tauri CLI did not install & exit /b 1 )
echo [grittailor] desktop toolchain ready
