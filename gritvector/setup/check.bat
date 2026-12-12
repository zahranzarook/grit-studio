@echo off
setlocal
cd /d "%~dp0.."
set "FAIL=0"
set "PY=backend\venv\Scripts\python.exe"
if not exist "%PY%" set "PY=python"
echo [gritvector] frontend typecheck and build
pushd frontend
call npm run build --silent || set "FAIL=1"
popd
echo [gritvector] engine compile
"%PY%" -m compileall -q backend\app || set "FAIL=1"
echo [gritvector] engine self-check
"%PY%" backend\gritvector_engine.py --selfcheck || set "FAIL=1"
"%PY%" setup\agents.py sync --check || set "FAIL=1"
echo [gritvector] no sparkle icon
"%PY%" -B setup\icon_rules.py || set "FAIL=1"
exit /b %FAIL%
