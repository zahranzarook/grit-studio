@echo off
setlocal
if not defined GRITSLIDES_CALLER_DIR set "GRITSLIDES_CALLER_DIR=%cd%"
cd /d "%~dp0.."
if not exist backend\venv\Scripts\activate.bat ( echo [gritslides] backend venv missing, run gritslides.bat install & exit /b 1 )
call backend\venv\Scripts\activate.bat
python setup\templates.py %*
exit /b %ERRORLEVEL%
