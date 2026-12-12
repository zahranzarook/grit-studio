@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat ( echo [gritvector] engine venv missing, run gritvector.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITVECTOR_HOST set "GRITVECTOR_HOST=127.0.0.1"
if not defined GRITVECTOR_PORT set "GRITVECTOR_PORT=8230"
uvicorn app.main:app --reload --host %GRITVECTOR_HOST% --port %GRITVECTOR_PORT%
