@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat ( echo [gritencode] engine venv missing, run gritencode.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITENCODE_PORT set "GRITENCODE_PORT=8270"
if not defined GRITENCODE_WINDOW_CLAIM for /f "delims=" %%i in ('python -c "import secrets; print(secrets.token_hex(24))"') do set "GRITENCODE_WINDOW_CLAIM=%%i"
echo [gritencode] open the window: http://localhost:5270/#claim=%GRITENCODE_WINDOW_CLAIM% (the link works once per engine start; keep it to yourself)
uvicorn app.main:app --reload --reload-dir app --host 127.0.0.1 --port %GRITENCODE_PORT%
