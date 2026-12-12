@echo off
setlocal
cd /d "%~dp0"
where py >nul 2>nul && (set "PYBIN=py -3.12") || (set "PYBIN=python")
where npm >nul 2>nul || ( echo [gritpublish] Node.js 22.12 or newer is needed & exit /b 1 )
node -e "const [a,b]=process.versions.node.split('.').map(Number);process.exit(a>22||(a===22&&b>=12)?0:1)" || ( echo [gritpublish] Node.js 22.12 or newer is needed & exit /b 1 )
echo [gritpublish] engine: backend\venv
if not exist backend\venv\Scripts\python.exe %PYBIN% -m venv backend\venv
if errorlevel 1 ( echo [gritpublish] Python 3.12 is needed & exit /b 1 )
backend\venv\Scripts\python.exe -m pip install -q --require-hashes -r backend\requirements.lock
if errorlevel 1 exit /b 1
echo [gritpublish] deep checks: Playwright is installed; no browser is downloaded; deep checks use a Chrome or Edge you already have
where cargo >nul 2>nul
if errorlevel 1 (
  echo [gritpublish] Rust is not installed, so .fweb projects cannot be opened yet. Get Rust from https://rustup.rs, then run setup\install_compiler.bat
) else (
  echo [gritpublish] compiler: backend\bin\gritsite-core.exe
  call setup\install_compiler.bat
  if errorlevel 1 ( echo [gritpublish] the core build failed ^(see above^) & exit /b 1 )
)
echo [gritpublish] interface: frontend\node_modules
pushd frontend
call npm ci --no-audit --no-fund
popd
echo [gritpublish] done. Start with gritpublish.bat (then open http://localhost:5280); gritpublish.bat agents install connects Claude Code, Codex and Cursor
