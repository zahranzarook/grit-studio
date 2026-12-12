@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat ( echo [gritcode] backend venv missing, run gritcode.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITCODE_PORT set "GRITCODE_PORT=5655"
uvicorn app.main:app --reload --host 127.0.0.1 --port %GRITCODE_PORT%
