@echo off
setlocal
cd /d "%~dp0"
set "BACKEND=%cd%"
for %%r in ("%~dp0..") do set "ROOT=%%~fr"
set "PYTHON_BIN=%BACKEND%\venv\Scripts\python.exe"
if defined GRITBOARD_PYTHON set "PYTHON_BIN=%GRITBOARD_PYTHON%"
if not exist "%PYTHON_BIN%" (echo [gritboard] the backend environment is missing: run gritboard.bat install & exit /b 1)
where rustc >nul 2>nul || (echo [gritboard] rustc is required to name the sidecar for this computer & exit /b 1)
if defined GRITBOARD_TARGET (set "TRIPLE=%GRITBOARD_TARGET%") else (for /f "tokens=2" %%t in ('rustc -vV ^| findstr /b "host:"') do set "TRIPLE=%%t")
if not defined TRIPLE (echo [gritboard] rustc did not report a host target; set GRITBOARD_TARGET & exit /b 1)
if not exist "%ROOT%\frontend\dist\index.html" (echo [gritboard] the window is not built: run npm run build in frontend first & exit /b 1)
set "CORE=%ROOT%\native\gritboard-core\target\release\gritboard-core.exe"
if not exist "%CORE%" (echo [gritboard] the Rust core is not built: run gritboard.bat core first & exit /b 1)

"%PYTHON_BIN%" -m pip install --quiet -r requirements_desktop.txt
if errorlevel 1 exit /b 1
if exist build\pyinstaller rmdir /s /q build\pyinstaller
if exist dist-engine rmdir /s /q dist-engine
set "WINDOWED=--noconsole"
if "%GRITBOARD_ENGINE_WINDOWED%"=="0" set "WINDOWED="
"%PYTHON_BIN%" -m PyInstaller --noconfirm --clean --onefile %WINDOWED% --log-level WARN --name gritboard-engine --distpath dist-engine --workpath build\pyinstaller --specpath build\pyinstaller --paths "%BACKEND%" --add-data "%ROOT%\frontend\dist;frontend\dist" --add-data "%BACKEND%\app\bundled_models;app\bundled_models" --add-data "%ROOT%\THIRD-PARTY-NOTICES.txt;." --collect-submodules app --collect-submodules uvicorn --collect-submodules mcp.server --collect-submodules mcp.shared --collect-submodules mcp.client --hidden-import mcp.types --exclude-module mcp.cli --collect-submodules websockets --collect-submodules fontTools.ttLib.tables --hidden-import fontTools.subset --hidden-import pypdfium2 --hidden-import resvg_py --collect-all winpty "%BACKEND%\gritboard_engine.py"
if errorlevel 1 exit /b 1

if not exist "%ROOT%\src-tauri\binaries" mkdir "%ROOT%\src-tauri\binaries"
copy /y dist-engine\gritboard-engine.exe "%ROOT%\src-tauri\binaries\gritboard-engine-%TRIPLE%.exe" >nul
if errorlevel 1 exit /b 1
copy /y "%CORE%" "%ROOT%\src-tauri\binaries\gritboard-core-%TRIPLE%.exe" >nul
if errorlevel 1 exit /b 1
"%ROOT%\src-tauri\binaries\gritboard-engine-%TRIPLE%.exe" --selfcheck > "%BACKEND%\build\selfcheck.txt" 2>&1
set "SELFCHECK=%errorlevel%"
type "%BACKEND%\build\selfcheck.txt"
if not "%SELFCHECK%"=="0" exit /b 1
echo [gritboard] sidecars ready: gritboard-engine-%TRIPLE%.exe and gritboard-core-%TRIPLE%.exe
exit /b 0
