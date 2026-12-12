@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat ( echo [gritbricks] backend venv missing, run gritbricks.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITBRICKS_PORT set "GRITBRICKS_PORT=8410"
set "RELOAD="
if "%GRITBRICKS_RELOAD%"=="1" set "RELOAD=--reload --reload-dir app"
if /i "%~1"=="--reload" set "RELOAD=--reload --reload-dir app"
uvicorn app.main:app %RELOAD% --host 127.0.0.1 --port %GRITBRICKS_PORT%
