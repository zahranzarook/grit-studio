@echo off
setlocal
cd /d "%~dp0.."
if not defined GRITCITE_ENGINE_PORT set "GRITCITE_ENGINE_PORT=8330"
if not defined GRITCITE_UI_PORT set "GRITCITE_UI_PORT=5330"
set "ADDRESS=http://localhost:%GRITCITE_UI_PORT%"
if not defined GRITCITE_DESKTOP (
  for /f %%i in ('powershell -NoProfile -Command "-join ((48..57)+(97..122) ^| Get-Random -Count 24 ^| ForEach-Object { [char]$_ })"') do set "GRITCITE_LAUNCH_CODE=%%i"
  set "ADDRESS=%ADDRESS%/#launch=%GRITCITE_LAUNCH_CODE%"
)
start "gritcite engine" cmd /k "cd /d %cd%\backend && boot_backend.bat"
start "gritcite window" cmd /k "cd /d %cd%\frontend && boot_frontend.bat"
echo [gritcite] engine http://127.0.0.1:%GRITCITE_ENGINE_PORT%
echo [gritcite] open the window at: %ADDRESS%
