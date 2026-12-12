@echo off
setlocal
cd /d "%~dp0.."
if not defined GRITBRICKS_PORT set "GRITBRICKS_PORT=8410"
for /f %%i in ('powershell -NoProfile -Command "[guid]::NewGuid().ToString('N')+[guid]::NewGuid().ToString('N')"') do set "GRITBRICKS_WINDOW_CLAIM=%%i"
start "GritBricks engine" cmd /k "cd /d %cd% && setup\boot_backend.bat"
set "CLAIM_SHOWN=%GRITBRICKS_WINDOW_CLAIM%"
set "GRITBRICKS_WINDOW_CLAIM="
start "GritBricks frontend" cmd /k "cd /d %cd% && setup\boot_frontend.bat"
echo [gritbricks] open the window at http://localhost:5410/#claim=%CLAIM_SHOWN% (once; it keeps its key on reload) and engine http://127.0.0.1:%GRITBRICKS_PORT%
exit /b 0
