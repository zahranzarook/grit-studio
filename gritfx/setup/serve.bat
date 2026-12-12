@echo off
setlocal
cd /d "%~dp0.."
if not exist frontend\dist\index.html call setup\build_frontend.bat
call backend\venv\Scripts\activate.bat
set "GRITFX_DIST=%cd%\frontend\dist"
cd backend
if not defined GRITFX_PORT set "GRITFX_PORT=8250"
echo [gritfx] serving http://127.0.0.1:%GRITFX_PORT%
uvicorn app.main:app --host 127.0.0.1 --port %GRITFX_PORT%
