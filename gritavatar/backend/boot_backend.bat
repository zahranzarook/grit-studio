@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat ( echo [gritavatar] backend venv missing, run gritavatar.bat install & exit /b 1 )
call venv\Scripts\activate.bat
if not defined GRITAVATAR_HOST set "GRITAVATAR_HOST=127.0.0.1"
if not defined GRITAVATAR_PORT set "GRITAVATAR_PORT=8420"
if "%GRITAVATAR_PORT%"=="6320" goto :clash
if "%GRITAVATAR_PORT%"=="6321" goto :clash
python -c "import socket; socket.socket().bind(('127.0.0.1', int('%GRITAVATAR_PORT%')))" 2>nul || goto :taken
set "WATCH="
if "%GRITAVATAR_RELOAD%"=="1" set "WATCH=--reload --reload-dir app"
if /i "%~1"=="--reload" set "WATCH=--reload --reload-dir app"
uvicorn app.main:app %WATCH% --host %GRITAVATAR_HOST% --port %GRITAVATAR_PORT%
exit /b %ERRORLEVEL%
:clash
echo [gritavatar] error: GRITAVATAR_PORT is %GRITAVATAR_PORT%, a port the window takes: 6320 for the window, 6321 for its preview. Unset GRITAVATAR_PORT to use 8420, or set it to another free port.
exit /b 1
:taken
echo [gritavatar] error: port %GRITAVATAR_PORT%, the engine's, is taken by another program or is not a port number. Stop that program, or set GRITAVATAR_PORT to a free port.
exit /b 1
