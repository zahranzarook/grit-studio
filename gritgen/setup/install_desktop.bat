@echo off
setlocal EnableExtensions
cd /d "%~dp0.."
set "ROOT=%CD%"
if exist "%USERPROFILE%\.cargo\bin" set "PATH=%USERPROFILE%\.cargo\bin;%PATH%"
where cargo >nul 2>nul
if errorlevel 1 goto norust
where rustc >nul 2>nul
if errorlevel 1 goto norust
for /f "tokens=2" %%v in ('rustc --version') do echo [gritgen] Rust present: rustc %%v
where npm >nul 2>nul
if errorlevel 1 goto nonpm
if not exist backend\venv\Scripts\activate.bat goto novenv
if not exist backend\requirements_desktop.txt goto noreqd
call backend\venv\Scripts\activate.bat
set "PI_BEFORE="
for /f "usebackq delims=" %%v in (`python -c "import importlib.metadata as m; print(m.version('pyinstaller'))" 2^>nul`) do set "PI_BEFORE=%%v"
python -m pip install -q -r backend\requirements_desktop.txt
if errorlevel 1 exit /b 1
set "PI_AFTER="
for /f "usebackq delims=" %%v in (`python -c "import importlib.metadata as m; print(m.version('pyinstaller'))" 2^>nul`) do set "PI_AFTER=%%v"
if not defined PI_BEFORE echo [gritgen] installed PyInstaller %PI_AFTER% into backend\venv
if defined PI_BEFORE if not "%PI_BEFORE%"=="%PI_AFTER%" echo [gritgen] changed PyInstaller %PI_BEFORE% to %PI_AFTER% in backend\venv
if defined PI_BEFORE if "%PI_BEFORE%"=="%PI_AFTER%" echo [gritgen] PyInstaller %PI_AFTER% already installed
set "TAURI=%ROOT%\frontend\node_modules\.bin\tauri.cmd"
if exist "%TAURI%" goto hastauri
findstr /c:"@tauri-apps/cli" frontend\package.json >nul 2>nul
if not errorlevel 1 goto listed
cd /d "%ROOT%\frontend"
call npm install --save-dev --save-exact @tauri-apps/cli@2.12.4
if errorlevel 1 exit /b 1
echo [gritgen] added @tauri-apps/cli 2.12.4 as a devDependency in frontend\package.json
goto tauridone
:listed
cd /d "%ROOT%\frontend"
call npm install
if errorlevel 1 exit /b 1
echo [gritgen] Tauri CLI is listed in frontend\package.json, ran npm install to restore it
goto tauridone
:hastauri
echo [gritgen] Tauri CLI already present
:tauridone
if not exist "%TAURI%" goto stilltauri
echo [gritgen] Tauri CLI version:
call "%TAURI%" --version
echo [gritgen] desktop toolchain ready
exit /b 0

:norust
echo [gritgen] error: Rust is not installed. Install it from https://rustup.rs and the Visual Studio Build Tools with the C++ workload, then run gritgen.bat install-desktop again
exit /b 1
:nonpm
echo [gritgen] error: npm is required, it ships with Node
exit /b 1
:novenv
echo [gritgen] error: backend venv missing, run gritgen.bat install
exit /b 1
:noreqd
echo [gritgen] error: backend\requirements_desktop.txt not found
exit /b 1
:stilltauri
echo [gritgen] error: the Tauri CLI is still missing after npm install
exit /b 1
