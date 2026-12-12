@echo off
setlocal
cd /d "%~dp0"
set "PYTHON_BIN=%~dp0venv\Scripts\python.exe"
if defined GRITBOARD_PYTHON set "PYTHON_BIN=%GRITBOARD_PYTHON%"
if not exist "%PYTHON_BIN%" (
  echo Run gritboard_oc_install.bat or set GRITBOARD_PYTHON to an installed Python executable. 1>&2
  exit /b 1
)
"%PYTHON_BIN%" -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8320
exit /b %errorlevel%
