@echo off
setlocal
cd /d "%~dp0.."
if not defined GRITDEPTH_PORT set "GRITDEPTH_PORT=8294"
if "%GRITDEPTH_PORT%"=="5294" goto :clash
if "%GRITDEPTH_PORT%"=="5295" goto :clash
for /f %%i in ('powershell -NoProfile -Command "[guid]::NewGuid().ToString('N')+[guid]::NewGuid().ToString('N')"') do set "GRITDEPTH_WINDOW_CLAIM=%%i"
start "GritDepth engine" cmd /k "cd /d %cd% && setup\boot_backend.bat"
set "CLAIM_SHOWN=%GRITDEPTH_WINDOW_CLAIM%"
set "GRITDEPTH_WINDOW_CLAIM="
start "GritDepth frontend" cmd /k "cd /d %cd% && setup\boot_frontend.bat"
echo [gritdepth] open the window at http://localhost:5294/#claim=%CLAIM_SHOWN% (once; it keeps its key on reload) and engine http://127.0.0.1:%GRITDEPTH_PORT%
exit /b 0
:clash
echo [gritdepth] error: GRITDEPTH_PORT is %GRITDEPTH_PORT%, a port the window takes: 5294 for the window, 5295 for its preview. Unset GRITDEPTH_PORT to use 8294, or set it to another free port.
exit /b 1
