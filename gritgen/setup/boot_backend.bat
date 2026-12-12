@echo off
setlocal EnableExtensions
title gritgen engine
cd /d "%~dp0..\backend"
if not exist venv\Scripts\activate.bat goto novenv
call venv\Scripts\activate.bat
if not defined GRITGEN_DEV set "GRITGEN_DEV=1"
if not defined GRITGEN_PORT set "GRITGEN_PORT=8400"
python -m uvicorn app.main:app --reload --reload-dir app --host 127.0.0.1 --port %GRITGEN_PORT%
exit /b %errorlevel%

:novenv
echo [gritgen] error: backend venv missing, run gritgen.bat install
exit /b 1
