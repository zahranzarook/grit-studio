@echo off
setlocal
cd /d "%~dp0.."
if not exist frontend\dist\index.html call setup\build_frontend.bat
set "GRITLAYOUT_DIST=%cd%\frontend\dist"
cd backend
if not exist venv\Scripts\activate.bat ( echo [gritlayout] engine venv missing, run gritlayout.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITLAYOUT_HOST set "GRITLAYOUT_HOST=127.0.0.1"
if not defined GRITLAYOUT_PORT set "GRITLAYOUT_PORT=8196"
echo [gritlayout] serving http://%GRITLAYOUT_HOST%:%GRITLAYOUT_PORT%
uvicorn app.main:app --host %GRITLAYOUT_HOST% --port %GRITLAYOUT_PORT%
