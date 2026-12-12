@echo off
setlocal
cd /d "%~dp0.."
if not exist backend\venv\Scripts\activate.bat ( echo [gritbricks] error: engine venv missing, run gritbricks.bat install 1>&2 & exit /b 1 )
call backend\venv\Scripts\activate.bat
python setup\agents.py %*
exit /b %ERRORLEVEL%
