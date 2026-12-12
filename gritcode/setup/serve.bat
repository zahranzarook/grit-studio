@echo off
setlocal
cd /d "%~dp0.."
if not exist frontend\dist\index.html ( pushd frontend & call npm run build & popd )
set "GRITCODE_DIST=%cd%\frontend\dist"
cd backend
if not exist venv\Scripts\activate.bat ( echo [gritcode] backend venv missing, run gritcode.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITCODE_PORT set "GRITCODE_PORT=5655"
echo [gritcode] serving http://127.0.0.1:%GRITCODE_PORT%
uvicorn app.main:app --host 127.0.0.1 --port %GRITCODE_PORT%
