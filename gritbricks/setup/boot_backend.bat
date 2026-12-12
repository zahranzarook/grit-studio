@echo off
setlocal
cd /d "%~dp0..\backend"
if not exist venv\Scripts\activate.bat ( echo [gritbricks] engine venv missing, run gritbricks.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITBRICKS_PORT set "GRITBRICKS_PORT=8410"
netstat -an | findstr /r /c:"127\.0\.0\.1:%GRITBRICKS_PORT% .*LISTENING" >nul && ( echo [gritbricks] error: port %GRITBRICKS_PORT% on 127.0.0.1 is taken, perhaps by another GritBricks; stop it, or set GRITBRICKS_PORT to a free port & exit /b 1 )
set "RELOAD="
if "%GRITBRICKS_RELOAD%"=="1" set "RELOAD=--reload --reload-dir app"
if /i "%~1"=="--reload" set "RELOAD=--reload --reload-dir app"
python -m uvicorn app.main:app %RELOAD% --host 127.0.0.1 --port %GRITBRICKS_PORT%
exit /b %ERRORLEVEL%
