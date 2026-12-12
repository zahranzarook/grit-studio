@echo off
setlocal EnableExtensions
cd /d "%~dp0.."
set "ROOT=%CD%"
set "LITE="
:parse
if "%~1"=="" goto parsed
if /i "%~1"=="--lite" goto flag_lite
echo [gritgen] error: unknown install option: %~1 - only --lite is accepted
exit /b 2
:flag_lite
set "LITE=1"
shift
goto parse
:parsed
call setup\find_python.bat
if not defined FC_PY goto nopython
where node >nul 2>nul
if errorlevel 1 goto badnode
node -e "const [m,n]=process.versions.node.split('.').map(Number);process.exit((m===20&&n>=19)||(m===22&&n>=12)||m>=23?0:1)" >nul 2>nul
if errorlevel 1 goto badnode
where npm >nul 2>nul
if errorlevel 1 goto nonpm
cd /d "%ROOT%\backend"
if exist venv\Scripts\activate.bat goto havevenv
echo [gritgen] creating backend\venv
%FC_PY% -m venv venv
if errorlevel 1 exit /b 1
:havevenv
call venv\Scripts\activate.bat
python -c "import sys; raise SystemExit(0 if sys.version_info >= (3, 11) else 1)"
if errorlevel 1 goto oldvenv
if not exist requirements.txt goto noreq
echo [gritgen] installing the engine from backend\requirements.txt
python -m pip install --upgrade pip
if errorlevel 1 exit /b 1
python -m pip install -r requirements.txt
if errorlevel 1 exit /b 1
if defined LITE echo [gritgen] --lite accepted: there are no optional heavy extras yet, so nothing is skipped
echo [gritgen] installing the frontend
cd /d "%ROOT%\frontend"
call npm install
if errorlevel 1 exit /b 1
echo [gritgen] done. Boot with gritgen.bat boot
exit /b 0

:nopython
echo [gritgen] error: Python 3.11 or newer is required
exit /b 1
:badnode
echo [gritgen] error: Node 20.19 or 22.12 or newer is required
exit /b 1
:nonpm
echo [gritgen] error: npm is required, it ships with Node
exit /b 1
:oldvenv
echo [gritgen] error: backend\venv uses Python older than 3.11, delete backend\venv and run gritgen.bat install again
exit /b 1
:noreq
echo [gritgen] error: backend\requirements.txt not found
exit /b 1
