@echo off
setlocal
cd /d "%~dp0.."
if not exist frontend\dist\index.html ( call setup\build_frontend.bat || exit /b 1 )
set "GRITPDF_DIST=%cd%\frontend\dist"
cd backend
if not exist venv\Scripts\activate.bat ( echo [gritpdf] backend venv missing, run gritpdf.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITPDF_HOST set "GRITPDF_HOST=127.0.0.1"
if not defined GRITPDF_PORT set "GRITPDF_PORT=8198"
echo [gritpdf] serving http://%GRITPDF_HOST%:%GRITPDF_PORT%
uvicorn app.main:app --host %GRITPDF_HOST% --port %GRITPDF_PORT%
