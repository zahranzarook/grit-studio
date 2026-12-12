@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat ( echo [gritphoto] backend venv missing, run gritphoto.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITPHOTO_HOST set "GRITPHOTO_HOST=127.0.0.1"
if not defined GRITPHOTO_PORT set "GRITPHOTO_PORT=8190"
uvicorn app.main:app --reload --host %GRITPHOTO_HOST% --port %GRITPHOTO_PORT%
