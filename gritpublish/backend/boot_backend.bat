@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\python.exe (
  echo [gritpublish] creating the backend venv
  py -3.12 -m venv venv || ( echo [gritpublish] Python 3.12 is needed & exit /b 1 )
  venv\Scripts\python.exe -m pip install -q -r requirements.txt || ( echo [gritpublish] installing the engine requirements failed & exit /b 1 )
)
if "%GRITPUBLISH_HOST%"=="" set "GRITPUBLISH_HOST=127.0.0.1"
if "%GRITPUBLISH_PORT%"=="" set "GRITPUBLISH_PORT=8280"
if "%GRITPUBLISH_RELOAD%"=="0" (
  venv\Scripts\python.exe -m uvicorn app.main:app --host %GRITPUBLISH_HOST% --port %GRITPUBLISH_PORT%
) else (
  venv\Scripts\python.exe -m uvicorn app.main:app --reload --reload-dir app --host %GRITPUBLISH_HOST% --port %GRITPUBLISH_PORT%
)
