@echo off
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat (
  echo [gritanimate] backend venv missing, run gritanimate_oc_install.bat
  exit /b 1
)
call venv\Scripts\activate.bat
if "%GRITANIMATE_PORT%"=="" set GRITANIMATE_PORT=9494
uvicorn app.main:app --reload --timeout-graceful-shutdown 3 --host 127.0.0.1 --port %GRITANIMATE_PORT%
