@echo off
setlocal EnableExtensions DisableDelayedExpansion
if not defined GRITBRICKS_CALLER_DIR set "GRITBRICKS_CALLER_DIR=%CD%"
cd /d "%~dp0.."
if not exist backend\venv\Scripts\activate.bat ( echo [gritbricks] error: engine venv missing, run gritbricks.bat install 1>&2 & exit /b 1 )
call backend\venv\Scripts\activate.bat
python setup\agent_launch.py antigravity %*
exit /b %ERRORLEVEL%
