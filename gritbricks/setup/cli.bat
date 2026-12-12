@echo off
setlocal EnableExtensions DisableDelayedExpansion
if not defined GRITBRICKS_CALLER_DIR set "GRITBRICKS_CALLER_DIR=%CD%"
cd /d "%~dp0..\backend"
if not exist venv\Scripts\activate.bat ( echo [gritbricks] engine venv missing, run gritbricks.bat install 1>&2 & exit /b 1 )
call venv\Scripts\activate.bat
if [%1]==[] goto :help
python gritbricks_engine.py %*
exit /b %ERRORLEVEL%
:help
python gritbricks_engine.py help
exit /b %ERRORLEVEL%
