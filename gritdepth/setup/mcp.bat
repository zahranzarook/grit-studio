@echo off
setlocal EnableExtensions DisableDelayedExpansion
cd /d "%~dp0..\backend"
if not exist venv\Scripts\python.exe ( echo [gritdepth] engine venv missing, run gritdepth.bat install 1>&2 & exit /b 1 )
"venv\Scripts\python.exe" gritdepth_engine.py mcp %*
exit /b %ERRORLEVEL%
