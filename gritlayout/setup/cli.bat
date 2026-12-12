@echo off
setlocal
if not defined GRITLAYOUT_CWD set "GRITLAYOUT_CWD=%CD%"
cd /d "%~dp0..\backend"
if not exist venv\Scripts\activate.bat ( echo [gritlayout] engine venv missing, run gritlayout.bat install & exit /b 1 )
call venv\Scripts\activate.bat
python -m app.cli %*
