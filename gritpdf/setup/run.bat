@echo off
setlocal
if not defined GRITPDF_CALLER_DIR set "GRITPDF_CALLER_DIR=%cd%"
cd /d "%~dp0.."
if not exist backend\venv\Scripts\activate.bat ( echo [gritpdf] backend venv missing, run gritpdf.bat install & exit /b 1 )
call backend\venv\Scripts\activate.bat
python setup\cli.py %*
exit /b %ERRORLEVEL%
