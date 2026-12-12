@echo off
setlocal
if not defined GRITCHEM_CALLER_DIR set "GRITCHEM_CALLER_DIR=%cd%"
cd /d "%~dp0..\backend"
if not exist venv\Scripts\python.exe ( echo [gritchem] backend venv missing, run gritchem.bat install & exit /b 1 )
venv\Scripts\python.exe -m app.cli %*
exit /b %ERRORLEVEL%
