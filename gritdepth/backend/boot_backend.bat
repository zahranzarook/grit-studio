@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat ( echo [gritdepth] backend venv missing, run gritdepth.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITDEPTH_HOST set "GRITDEPTH_HOST=127.0.0.1"
if not defined GRITDEPTH_PORT set "GRITDEPTH_PORT=8294"
if "%GRITDEPTH_PORT%"=="5294" goto :clash
if "%GRITDEPTH_PORT%"=="5295" goto :clash
python -c "import socket; socket.socket().bind(('127.0.0.1', int('%GRITDEPTH_PORT%')))" 2>nul || goto :taken
set "WATCH="
if "%GRITDEPTH_RELOAD%"=="1" set "WATCH=--reload --reload-dir app"
if /i "%~1"=="--reload" set "WATCH=--reload --reload-dir app"
uvicorn app.main:app %WATCH% --host %GRITDEPTH_HOST% --port %GRITDEPTH_PORT%
exit /b %ERRORLEVEL%
:clash
echo [gritdepth] error: GRITDEPTH_PORT is %GRITDEPTH_PORT%, a port the window takes: 5294 for the window, 5295 for its preview. Unset GRITDEPTH_PORT to use 8294, or set it to another free port.
exit /b 1
:taken
echo [gritdepth] error: port %GRITDEPTH_PORT%, the engine's, is taken by another program or is not a port number. Stop that program, or set GRITDEPTH_PORT to a free port.
exit /b 1
