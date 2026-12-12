@echo off
setlocal
cd /d "%~dp0.."
if not exist frontend\dist\index.html ( call setup\build_frontend.bat || exit /b 1 )
set "GRITCAD_DIST=%cd%\frontend\dist"
cd backend
if not exist venv\Scripts\activate.bat ( echo [GritCAD] engine venv missing, run GritCAD.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITCAD_HOST set "GRITCAD_HOST=127.0.0.1"
if not defined GRITCAD_PORT set "GRITCAD_PORT=8290"
echo [GritCAD] serving http://%GRITCAD_HOST%:%GRITCAD_PORT%
python -m uvicorn app.main:app --host %GRITCAD_HOST% --port %GRITCAD_PORT%
exit /b %ERRORLEVEL%
