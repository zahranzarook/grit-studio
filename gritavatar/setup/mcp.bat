@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%~dp0..\backend"
if not exist venv\Scripts\python.exe ( echo [gritavatar] engine venv missing, run gritavatar.bat install 1>&2 & exit /b 1 )
"venv\Scripts\python.exe" gritavatar_engine.py mcp %*
exit /b %ERRORLEVEL%
