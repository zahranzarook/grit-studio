@echo off
setlocal
cd /d "%~dp0.."
if not exist frontend\dist\index.html call setup\build_frontend.bat
call backend\venv\Scripts\activate.bat
set "GRITENCODE_DIST=%cd%\frontend\dist"
cd backend
if not defined GRITENCODE_PORT set "GRITENCODE_PORT=8270"
echo [gritencode] serving http://127.0.0.1:%GRITENCODE_PORT%
if not defined GRITENCODE_WINDOW_CLAIM for /f "delims=" %%i in ('python -c "import secrets; print(secrets.token_hex(24))"') do set "GRITENCODE_WINDOW_CLAIM=%%i"
echo [gritencode] open the window: http://127.0.0.1:%GRITENCODE_PORT%/#claim=%GRITENCODE_WINDOW_CLAIM% (the link works once per engine start; keep it to yourself)
uvicorn app.main:app --host 127.0.0.1 --port %GRITENCODE_PORT%
