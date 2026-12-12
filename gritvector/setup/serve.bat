@echo off
setlocal
cd /d "%~dp0.."
if not exist frontend\dist\index.html call setup\build_frontend.bat
set "GRITVECTOR_DIST=%cd%\frontend\dist"
cd backend
if not exist venv\Scripts\activate.bat ( echo [gritvector] engine venv missing, run gritvector.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITVECTOR_HOST set "GRITVECTOR_HOST=127.0.0.1"
if not defined GRITVECTOR_PORT set "GRITVECTOR_PORT=8230"
echo [gritvector] serving http://%GRITVECTOR_HOST%:%GRITVECTOR_PORT%
uvicorn app.main:app --host %GRITVECTOR_HOST% --port %GRITVECTOR_PORT%
