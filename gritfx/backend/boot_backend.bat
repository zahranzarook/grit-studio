@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat ( echo [gritfx] engine venv missing, run gritfx.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITFX_PORT set "GRITFX_PORT=8250"
uvicorn app.main:app --reload --reload-dir app --host 127.0.0.1 --port %GRITFX_PORT%
