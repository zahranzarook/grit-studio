@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%~dp0..\backend"
if not exist venv\Scripts\activate.bat ( echo [gritbricks] engine venv missing, run gritbricks.bat install 1>&2 & exit /b 1 )
call venv\Scripts\activate.bat
python gritbricks_engine.py mcp %*
exit /b %ERRORLEVEL%
