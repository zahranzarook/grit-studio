@echo off
setlocal EnableExtensions
cd /d "%~dp0.."
set "ROOT=%CD%"
if not exist backend\venv\Scripts\activate.bat goto novenv
if not exist frontend\node_modules goto nodeps
if not exist backend\gritgen_engine.py goto noentry
call backend\venv\Scripts\activate.bat
set "FAILED="
echo [gritgen] engine selfcheck
pushd "%ROOT%\backend"
python gritgen_engine.py --selfcheck
if errorlevel 1 set "FAILED=1"
popd
echo [gritgen] frontend typecheck
pushd "%ROOT%\frontend"
call npm run typecheck
if errorlevel 1 set "FAILED=1"
popd
if defined FAILED goto failed
echo [gritgen] selfcheck passed
exit /b 0

:failed
echo [gritgen] selfcheck failed, see the output above
exit /b 1
:novenv
echo [gritgen] error: backend venv missing, run gritgen.bat install
exit /b 1
:nodeps
echo [gritgen] error: frontend dependencies missing, run gritgen.bat install
exit /b 1
:noentry
echo [gritgen] error: backend\gritgen_engine.py not found
exit /b 1
