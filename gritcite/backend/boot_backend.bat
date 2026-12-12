@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat ( echo [gritcite] backend venv missing, run oc_install.bat & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITCITE_HOST set "GRITCITE_HOST=127.0.0.1"
if not defined GRITCITE_ENGINE_PORT set "GRITCITE_ENGINE_PORT=8330"
uvicorn app.main:app --reload --host %GRITCITE_HOST% --port %GRITCITE_ENGINE_PORT%
