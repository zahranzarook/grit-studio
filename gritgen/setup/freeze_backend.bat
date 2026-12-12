@echo off
setlocal EnableExtensions
cd /d "%~dp0.."
set "ROOT=%CD%"
if exist "%USERPROFILE%\.cargo\bin" set "PATH=%USERPROFILE%\.cargo\bin;%PATH%"
if not exist backend\venv\Scripts\activate.bat goto novenv
call backend\venv\Scripts\activate.bat
python -c "import PyInstaller" >nul 2>nul
if errorlevel 1 goto nopyi
if not exist backend\gritgen_engine.py goto noentry
set "TRIPLE=%GRITGEN_TARGET%"
if defined TRIPLE goto havetriple
for /f "tokens=2" %%t in ('rustc -vV ^| findstr /b "host:"') do set "TRIPLE=%%t"
:havetriple
if not defined TRIPLE goto norustc
if not exist frontend\dist\index.html call setup\build_frontend.bat
if errorlevel 1 exit /b 1
dir /s /b frontend\dist\*.map >nul 2>nul
if errorlevel 1 goto nomaps
call setup\build_frontend.bat
if errorlevel 1 exit /b 1
dir /s /b frontend\dist\*.map >nul 2>nul
if not errorlevel 1 goto havemaps
:nomaps
cd /d "%ROOT%\backend"
set "EXTRA="
if exist app\data set EXTRA=--add-data "%ROOT%\backend\app\data;data"
if exist "%ROOT%\setup\mcp_stdio.py" set EXTRA=%EXTRA% --add-data "%ROOT%\setup\mcp_stdio.py;."
if defined GRITGEN_PYI_ARCH set EXTRA=%EXTRA% --target-arch %GRITGEN_PYI_ARCH%
set EXTRA=%EXTRA% --collect-all winpty
for %%p in (build\pyinstaller dist-engine) do if exist %%p rmdir /s /q %%p
pyinstaller --noconfirm --clean --onefile --name gritgen-engine --distpath dist-engine --workpath build\pyinstaller --specpath build\pyinstaller --add-data "%ROOT%\frontend\dist;frontend_dist" --add-data "%ROOT%\backend\app\catalogue\data;app\catalogue\data" --add-data "%ROOT%\backend\app\pack;app\pack" --add-data "%ROOT%\THIRD-PARTY-NOTICES.txt;." --collect-submodules app --collect-submodules uvicorn --collect-submodules keyring --copy-metadata keyring --collect-submodules win32ctypes %EXTRA% "%ROOT%\backend\gritgen_engine.py"
if errorlevel 1 exit /b 1
if not exist "%ROOT%\src-tauri\binaries" mkdir "%ROOT%\src-tauri\binaries"
copy /y dist-engine\gritgen-engine.exe "%ROOT%\src-tauri\binaries\gritgen-engine-%TRIPLE%.exe" >nul
if errorlevel 1 exit /b 1
"%ROOT%\src-tauri\binaries\gritgen-engine-%TRIPLE%.exe" --selfcheck
if errorlevel 1 exit /b 1
echo {"jsonrpc":"2.0","id":1,"method":"ping"}| "%ROOT%\src-tauri\binaries\gritgen-engine-%TRIPLE%.exe" mcp --user-data-dir "%TEMP%\gritgen-mcp-smoke" | findstr /c:"\"id\"" >nul
set "SMOKE=%ERRORLEVEL%"
if exist "%TEMP%\gritgen-mcp-smoke" rmdir /s /q "%TEMP%\gritgen-mcp-smoke"
if not "%SMOKE%"=="0" goto nosmoke
echo [gritgen] sidecar ready: %ROOT%\src-tauri\binaries\gritgen-engine-%TRIPLE%.exe
exit /b 0

:nosmoke
echo [gritgen] error: engine mcp mode did not answer a ping
exit /b 1
:novenv
echo [gritgen] error: backend venv missing, run gritgen.bat install
exit /b 1
:nopyi
echo [gritgen] error: PyInstaller missing, run gritgen.bat install-desktop
exit /b 1
:noentry
echo [gritgen] error: backend\gritgen_engine.py not found
exit /b 1
:norustc
echo [gritgen] error: rustc not found, install Rust or set GRITGEN_TARGET
exit /b 1
:havemaps
echo [gritgen] error: frontend\dist still holds source maps, which the engine must not ship
exit /b 1
