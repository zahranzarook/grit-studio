@echo off
setlocal
cd /d "%~dp0..\backend"
if not exist venv\Scripts\activate.bat ( echo [GritCAD] engine venv missing, run GritCAD.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITCAD_HOST set "GRITCAD_HOST=127.0.0.1"
if not defined GRITCAD_PORT set "GRITCAD_PORT=8290"
python -m uvicorn app.main:app --reload --host %GRITCAD_HOST% --port %GRITCAD_PORT%
exit /b %ERRORLEVEL%
