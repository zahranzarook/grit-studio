@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat ( echo [gritchem] backend venv missing, run gritchem.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITCHEM_HOST set "GRITCHEM_HOST=127.0.0.1"
if not defined GRITCHEM_PORT set "GRITCHEM_PORT=8220"
uvicorn app.main:app --reload --host %GRITCHEM_HOST% --port %GRITCHEM_PORT%
