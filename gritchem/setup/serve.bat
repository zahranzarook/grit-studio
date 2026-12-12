@echo off
setlocal
cd /d "%~dp0.."
if not exist frontend\dist\index.html ( call setup\build_frontend.bat || exit /b 1 )
set "GRITCHEM_DIST=%cd%\frontend\dist"
cd backend
if not exist venv\Scripts\activate.bat ( echo [gritchem] backend venv missing, run gritchem.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITCHEM_HOST set "GRITCHEM_HOST=127.0.0.1"
if not defined GRITCHEM_PORT set "GRITCHEM_PORT=8220"
echo [gritchem] serving http://%GRITCHEM_HOST%:%GRITCHEM_PORT%
uvicorn app.main:app --host %GRITCHEM_HOST% --port %GRITCHEM_PORT%
