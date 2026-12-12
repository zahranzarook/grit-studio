@echo off
cd /d "%~dp0..\backend"
if not exist venv\Scripts\python.exe (echo [gritsite] run gritsite.bat install-backend first & exit /b 1)
if not defined GRITSITE_PORT set "GRITSITE_PORT=8240"
venv\Scripts\python.exe -m uvicorn app.main:app --reload --host 127.0.0.1 --port %GRITSITE_PORT%
exit /b %errorlevel%
