@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat ( echo [gritslides] backend venv missing, run gritslides.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITSLIDES_HOST if defined FORMSLD_HOST set "GRITSLIDES_HOST=%FORMSLD_HOST%"
if not defined GRITSLIDES_PORT if defined FORMSLD_PORT set "GRITSLIDES_PORT=%FORMSLD_PORT%"
if not defined GRITSLIDES_HOST set "GRITSLIDES_HOST=127.0.0.1"
if not defined GRITSLIDES_PORT set "GRITSLIDES_PORT=8197"
uvicorn app.main:app --reload --host %GRITSLIDES_HOST% --port %GRITSLIDES_PORT%
