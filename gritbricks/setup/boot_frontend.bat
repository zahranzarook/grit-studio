@echo off
setlocal
cd /d "%~dp0..\frontend"
if not exist node_modules ( echo [gritbricks] window packages missing, run gritbricks.bat install & exit /b 1 )
if not defined GRITBRICKS_BACKEND_PORT if defined GRITBRICKS_PORT set "GRITBRICKS_BACKEND_PORT=%GRITBRICKS_PORT%"
call npm run dev
exit /b %ERRORLEVEL%
