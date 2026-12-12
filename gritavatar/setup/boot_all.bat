@echo off
setlocal
cd /d "%~dp0.."
if not defined GRITAVATAR_PORT set "GRITAVATAR_PORT=8420"
if "%GRITAVATAR_PORT%"=="6320" goto :clash
if "%GRITAVATAR_PORT%"=="6321" goto :clash
for /f %%i in ('powershell -NoProfile -Command "[guid]::NewGuid().ToString('N')+[guid]::NewGuid().ToString('N')"') do set "GRITAVATAR_WINDOW_CLAIM=%%i"
start "GritAvatar engine" cmd /k "cd /d %cd% && setup\boot_backend.bat"
set "CLAIM_SHOWN=%GRITAVATAR_WINDOW_CLAIM%"
set "GRITAVATAR_WINDOW_CLAIM="
start "GritAvatar frontend" cmd /k "cd /d %cd% && setup\boot_frontend.bat"
echo [gritavatar] open the window at http://localhost:6320/#claim=%CLAIM_SHOWN% (once; it keeps its key on reload) and engine http://127.0.0.1:%GRITAVATAR_PORT%
exit /b 0
:clash
echo [gritavatar] error: GRITAVATAR_PORT is %GRITAVATAR_PORT%, a port the window takes: 6320 for the window, 6321 for its preview. Unset GRITAVATAR_PORT to use 8420, or set it to another free port.
exit /b 1
