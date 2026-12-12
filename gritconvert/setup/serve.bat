@echo off
setlocal
cd /d "%~dp0.."
if not exist frontend\dist\index.html call setup\build_frontend.bat
cd backend
if not exist venv\Scripts\activate.bat ( echo [gritconvert] backend venv missing, run gritconvert.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITCONVERT_PORT set "GRITCONVERT_PORT=8360"
echo [gritconvert] serving http://127.0.0.1:%GRITCONVERT_PORT%
python -m uvicorn app.main:app --host 127.0.0.1 --port %GRITCONVERT_PORT%
