@echo off
setlocal EnableExtensions
cd /d "%~dp0.."
set "ROOT=%CD%"
set "DESKTOP="
:parse
if "%~1"=="" goto parsed
if /i "%~1"=="--desktop" goto flag_desktop
echo [gritgen] error: unknown boot option: %~1 - only --desktop is accepted
exit /b 2
:flag_desktop
set "DESKTOP=1"
shift
goto parse
:parsed
if not exist backend\venv\Scripts\activate.bat goto novenv
if not exist frontend\node_modules goto nodeps
if not defined DESKTOP goto skiptauri
if exist "%USERPROFILE%\.cargo\bin" set "PATH=%USERPROFILE%\.cargo\bin;%PATH%"
where cargo >nul 2>nul
if errorlevel 1 goto norust
if not exist frontend\node_modules\.bin\tauri.cmd goto notauri
for /f "tokens=2" %%t in ('rustc -vV ^| findstr /b "host:"') do set "HOSTTRIPLE=%%t"
if not defined HOSTTRIPLE goto norust
if not exist src-tauri\binaries mkdir src-tauri\binaries
if exist "src-tauri\binaries\gritgen-engine-%HOSTTRIPLE%.exe" goto havesidecar
type nul > "src-tauri\binaries\gritgen-engine-%HOSTTRIPLE%.exe"
echo [gritgen] created an empty placeholder src-tauri\binaries\gritgen-engine-%HOSTTRIPLE%.exe so the dev shell compiles, desktop build freezes the real engine
:havesidecar
if exist frontend\dist\index.html goto havedist
echo [gritgen] frontend\dist is missing and the window loads the engine-served build, building it once
call setup\build_frontend.bat
if errorlevel 1 exit /b 1
:havedist
:skiptauri
set "GRITGEN_DEV=1"
if not defined GRITGEN_PORT set "GRITGEN_PORT=8400"
set "GRITGEN_VITE_PORT=5400"
set "GRITGEN_BACKEND_PORT=%GRITGEN_PORT%"
if defined DESKTOP if not "%GRITGEN_PORT%"=="8400" goto desktopport
if not defined GRITGEN_BOOT_WAIT set "GRITGEN_BOOT_WAIT=60"
netstat -ano | findstr /r /c:":%GRITGEN_PORT% .*LISTENING" >nul
if not errorlevel 1 goto busyengine
netstat -ano | findstr /r /c:":%GRITGEN_VITE_PORT% .*LISTENING" >nul
if not errorlevel 1 goto busyvite

set "ENGINE_PID="
set "VITE_PID="
for /f "usebackq delims=" %%p in (`powershell -NoProfile -ExecutionPolicy Bypass -File "%ROOT%\setup\spawn.ps1" "%ROOT%\setup\boot_backend.bat"`) do set "ENGINE_PID=%%p"
if not defined ENGINE_PID goto spawnfail
for /f "usebackq delims=" %%p in (`powershell -NoProfile -ExecutionPolicy Bypass -File "%ROOT%\setup\spawn.ps1" "%ROOT%\setup\boot_frontend.bat"`) do set "VITE_PID=%%p"
if not defined VITE_PID goto spawnfail

echo [gritgen] starting the engine on http://127.0.0.1:%GRITGEN_PORT% and Vite on http://localhost:%GRITGEN_VITE_PORT%
set /a WAITED=0
:waitengine
curl.exe -s -f -o nul --max-time 2 http://127.0.0.1:%GRITGEN_PORT%/api/health
if not errorlevel 1 goto engineup
set /a WAITED+=1
if %WAITED% geq %GRITGEN_BOOT_WAIT% goto enginefail
ping -n 2 127.0.0.1 >nul
goto waitengine
:engineup
set /a WAITED=0
:waitvite
curl.exe -s -f -o nul --max-time 2 http://localhost:%GRITGEN_VITE_PORT%/
if not errorlevel 1 goto viteup
set /a WAITED+=1
if %WAITED% geq %GRITGEN_BOOT_WAIT% goto vitefail
ping -n 2 127.0.0.1 >nul
goto waitvite
:viteup
echo [gritgen] ready
echo [gritgen]   engine   http://127.0.0.1:%GRITGEN_PORT%/api/health
if defined DESKTOP goto rundesktop
echo [gritgen]   open     http://localhost:%GRITGEN_VITE_PORT%/  - add --desktop to open the window instead
echo [gritgen] press any key here to stop the engine and Vite, or close their two windows
pause >nul
set "CODE=0"
goto stopall

:rundesktop
echo [gritgen]   frontend http://localhost:%GRITGEN_VITE_PORT%/
echo [gritgen] opening the desktop window, close it to stop everything
call frontend\node_modules\.bin\tauri.cmd dev
set "CODE=%errorlevel%"
goto stopall

:stopall
taskkill /PID %ENGINE_PID% /T /F >nul 2>nul
taskkill /PID %VITE_PID% /T /F >nul 2>nul
echo [gritgen] stopped
exit /b %CODE%

:enginefail
echo [gritgen] error: the engine did not answer /api/health within %GRITGEN_BOOT_WAIT% seconds, see its window
set "CODE=1"
goto stopall
:vitefail
echo [gritgen] error: Vite did not answer within %GRITGEN_BOOT_WAIT% seconds, see its window
set "CODE=1"
goto stopall
:spawnfail
echo [gritgen] error: could not start the engine and Vite windows
set "CODE=1"
if defined ENGINE_PID goto stopall
exit /b 1

:novenv
echo [gritgen] error: backend venv missing, run gritgen.bat install
exit /b 1
:nodeps
echo [gritgen] error: frontend dependencies missing, run gritgen.bat install
exit /b 1
:norust
echo [gritgen] error: Rust is not installed, run gritgen.bat install-desktop
exit /b 1
:notauri
echo [gritgen] error: the Tauri CLI is missing, run gritgen.bat install-desktop
exit /b 1
:desktopport
echo [gritgen] error: --desktop attaches to the engine on port 8400, clear GRITGEN_PORT
exit /b 1
:busyengine
echo [gritgen] error: port %GRITGEN_PORT% is already in use, stop the other process first
exit /b 1
:busyvite
echo [gritgen] error: port %GRITGEN_VITE_PORT% is already in use, stop the other process first
exit /b 1
