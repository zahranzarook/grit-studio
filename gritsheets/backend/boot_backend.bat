@echo off
cd /d "%~dp0"
call venv\Scripts\activate.bat
if "%GRITSHEETS_HOST%"=="" set GRITSHEETS_HOST=127.0.0.1
if "%GRITSHEETS_PORT%"=="" set GRITSHEETS_PORT=8199
uvicorn app.main:app --reload --host %GRITSHEETS_HOST% --port %GRITSHEETS_PORT%
