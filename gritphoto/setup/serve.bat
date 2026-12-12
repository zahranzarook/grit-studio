@echo off
setlocal
cd /d "%~dp0.."
if not exist frontend\dist\index.html call setup\build_frontend.bat
set "GRITPHOTO_DIST=%cd%\frontend\dist"
cd backend
if not exist venv\Scripts\activate.bat ( echo [gritphoto] backend venv missing, run gritphoto.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITPHOTO_HOST set "GRITPHOTO_HOST=127.0.0.1"
if not defined GRITPHOTO_PORT set "GRITPHOTO_PORT=8190"
echo [gritphoto] serving http://%GRITPHOTO_HOST%:%GRITPHOTO_PORT%
uvicorn app.main:app --host %GRITPHOTO_HOST% --port %GRITPHOTO_PORT%
