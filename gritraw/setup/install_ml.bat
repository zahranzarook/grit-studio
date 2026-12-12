@echo off
setlocal
cd /d "%~dp0..\backend"
if not exist venv\Scripts\activate.bat ( echo [gritraw] engine venv missing, run gritraw.bat install & exit /b 1 )
call venv\Scripts\activate.bat
pip install -r requirements_ml.txt || exit /b 1
echo [gritraw] AI extras ready; each model downloads on first use, pinned to its SHA-256
