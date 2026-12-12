@echo off
setlocal
cd /d "%~dp0.."
set "ROOT=%cd%"
if not exist backend\venv\Scripts\activate.bat ( echo [gritbricks] engine venv missing, run gritbricks.bat install & exit /b 1 )
call backend\venv\Scripts\activate.bat
python -c "import PyInstaller" >nul 2>nul || ( echo [gritbricks] PyInstaller missing, run gritbricks.bat install-desktop & exit /b 1 )
if not exist frontend\dist\index.html ( call setup\build_frontend.bat || exit /b 1 )
cd backend
set "EXTRA="
python -c "import winpty" >nul 2>nul && set "EXTRA=--hidden-import winpty --collect-binaries winpty"
if exist "%ROOT%\backend\app\data" set EXTRA=%EXTRA% --add-data "%ROOT%\backend\app\data;app\data"
set EXTRA=%EXTRA% --add-data "%ROOT%\backend\app\connect\kinds\*.json;app\connect\kinds" --add-data "%ROOT%\backend\app\connect\*.json;app\connect" --add-data "%ROOT%\backend\app\library\*.json;app\library"
if exist build\pyinstaller rmdir /s /q build\pyinstaller
if exist dist-engine rmdir /s /q dist-engine
set "PYTHONPATH=%ROOT%\backend;%PYTHONPATH%"
pyinstaller --noconfirm --clean --onedir --name gritbricks-engine --distpath dist-engine --workpath build\pyinstaller --specpath build\pyinstaller --add-data "%ROOT%\frontend\dist;frontend_dist" --paths "%ROOT%\backend" --collect-submodules app --collect-submodules uvicorn %EXTRA% "%ROOT%\backend\gritbricks_engine.py" || exit /b 1
if exist "%ROOT%\src-tauri\engine" rmdir /s /q "%ROOT%\src-tauri\engine"
xcopy /e /i /y /q dist-engine\gritbricks-engine "%ROOT%\src-tauri\engine" >nul || exit /b 1
"%ROOT%\src-tauri\engine\gritbricks-engine.exe" --selfcheck || exit /b 1
echo [gritbricks] engine folder ready: %ROOT%\src-tauri\engine
exit /b 0
