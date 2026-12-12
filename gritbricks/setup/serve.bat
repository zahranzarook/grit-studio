@echo off
setlocal
cd /d "%~dp0.."
if not exist frontend\dist\index.html ( call setup\build_frontend.bat || exit /b 1 )
set "GRITBRICKS_DIST=%cd%\frontend\dist"
cd backend
if not exist venv\Scripts\activate.bat ( echo [gritbricks] engine venv missing, run gritbricks.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITBRICKS_PORT set "GRITBRICKS_PORT=8410"
netstat -an | findstr /r /c:"127\.0\.0\.1:%GRITBRICKS_PORT% .*LISTENING" >nul && ( echo [gritbricks] error: port %GRITBRICKS_PORT% on 127.0.0.1 is taken, perhaps by another GritBricks; stop it, or set GRITBRICKS_PORT to a free port & exit /b 1 )
for /f %%i in ('python -c "import secrets; print(secrets.token_hex(24))"') do set "GRITBRICKS_WINDOW_CLAIM=%%i"
echo [gritbricks] open the window at http://127.0.0.1:%GRITBRICKS_PORT%/#claim=%GRITBRICKS_WINDOW_CLAIM% (once; it keeps its key on reload)
python -m uvicorn app.main:app --host 127.0.0.1 --port %GRITBRICKS_PORT%
exit /b %ERRORLEVEL%
