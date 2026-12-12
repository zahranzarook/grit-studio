@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat ( echo [gritwriter] backend venv missing, run gritwriter.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITWRITER_HOST set "GRITWRITER_HOST=127.0.0.1"
if not defined GRITWRITER_ENGINE_PORT set "GRITWRITER_ENGINE_PORT=8210"
uvicorn app.main:app --reload --host %GRITWRITER_HOST% --port %GRITWRITER_ENGINE_PORT%
