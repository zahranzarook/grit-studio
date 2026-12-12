@echo off
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat (echo [gritrig] backend venv missing, run backend\oc_install.bat & exit /b 1)
call venv\Scripts\activate.bat
if "%GRITRIG_PORT%"=="" set "GRITRIG_PORT=8370"
python gritrig_engine.py
