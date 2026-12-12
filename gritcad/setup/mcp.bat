@echo off
setlocal
cd /d "%~dp0..\backend"
if not exist venv\Scripts\activate.bat ( echo [GritCAD] engine venv missing, run GritCAD.bat install 1>&2 & exit /b 1 )
call venv\Scripts\activate.bat
python gritcad_engine.py mcp %*
exit /b %ERRORLEVEL%
