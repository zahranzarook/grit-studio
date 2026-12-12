@echo off
setlocal
cd /d "%~dp0.."
if not exist frontend\dist\index.html call setup\build_frontend.bat
set "GRITRAW_DIST=%cd%\frontend\dist"
cd backend
if not exist venv\Scripts\activate.bat ( echo [gritraw] engine venv missing, run gritraw.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITRAW_HOST set "GRITRAW_HOST=127.0.0.1"
if not defined GRITRAW_PORT set "GRITRAW_PORT=8390"
echo [gritraw] serving http://%GRITRAW_HOST%:%GRITRAW_PORT%
uvicorn app.main:app --host %GRITRAW_HOST% --port %GRITRAW_PORT%
