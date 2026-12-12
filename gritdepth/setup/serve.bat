@echo off
setlocal
cd /d "%~dp0.."
if not exist frontend\dist\index.html ( call setup\build_frontend.bat || exit /b 1 )
set "GRITDEPTH_DIST=%cd%\frontend\dist"
cd backend
if not exist venv\Scripts\activate.bat ( echo [gritdepth] engine venv missing, run gritdepth.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITDEPTH_PORT set "GRITDEPTH_PORT=8294"
python -c "import socket; socket.socket().bind(('127.0.0.1', int('%GRITDEPTH_PORT%')))" 2>nul || goto :taken
for /f %%i in ('python -c "import secrets; print(secrets.token_hex(24))"') do set "GRITDEPTH_WINDOW_CLAIM=%%i"
echo [gritdepth] open the window at http://127.0.0.1:%GRITDEPTH_PORT%/#claim=%GRITDEPTH_WINDOW_CLAIM% (once; it keeps its key on reload)
python -m uvicorn app.main:app --host 127.0.0.1 --port %GRITDEPTH_PORT%
exit /b %ERRORLEVEL%
:taken
echo [gritdepth] error: port %GRITDEPTH_PORT%, the engine's, is taken by another program or is not a port number. Stop that program, or set GRITDEPTH_PORT to a free port.
exit /b 1
