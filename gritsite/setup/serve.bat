@echo off
cd /d "%~dp0.."
if not exist frontend\dist\index.html (echo [gritsite] run gritsite.bat build first & exit /b 1)
if not exist backend\venv\Scripts\python.exe (echo [gritsite] run gritsite.bat install-backend first & exit /b 1)
if not defined GRITSITE_PORT set "GRITSITE_PORT=8240"
cd backend
venv\Scripts\python.exe -m uvicorn app.main:app --host 127.0.0.1 --port %GRITSITE_PORT%
exit /b %errorlevel%
