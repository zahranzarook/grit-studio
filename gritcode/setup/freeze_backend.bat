@echo off
setlocal
cd /d "%~dp0.."
set "ROOT=%cd%"
if not exist backend\venv\Scripts\activate.bat ( echo [gritcode] backend venv missing, run gritcode.bat install & exit /b 1 )
call backend\venv\Scripts\activate.bat
python -c "import PyInstaller" >nul 2>nul || ( echo [gritcode] PyInstaller missing, run: pip install -r backend\requirements_build.txt & exit /b 1 )
set "DIST=%ROOT%\frontend\dist"
if defined GRITCODE_FRONTEND_DIST set "DIST=%GRITCODE_FRONTEND_DIST%"
if not exist "%DIST%\index.html" ( echo [gritcode] the built window is missing at %DIST%, run build_app.bat & exit /b 1 )
set "WORK=%ROOT%\backend"
if defined GRITCODE_FREEZE_WORK set "WORK=%GRITCODE_FREEZE_WORK%"
set "OUT=%ROOT%\src-tauri\engine"
if defined GRITCODE_ENGINE_OUT set "OUT=%GRITCODE_ENGINE_OUT%"
if exist "%WORK%\build\pyinstaller" rmdir /s /q "%WORK%\build\pyinstaller"
if exist "%WORK%\dist-engine" rmdir /s /q "%WORK%\dist-engine"
cd backend
pyinstaller --noconfirm --clean --onedir --name gritcode-engine --distpath "%WORK%\dist-engine" --workpath "%WORK%\build\pyinstaller" --specpath "%WORK%\build\pyinstaller" --add-data "%DIST%;frontend_dist" --add-data "%ROOT%\backend\app\templates;app/templates" --add-data "%ROOT%\backend\presets\graphs;presets/graphs" --add-data "%ROOT%\backend\presets\plugins;presets/plugins" --add-data "%ROOT%\backend\presets\skills;presets/skills" --add-data "%ROOT%\backend\app\services\recipes\presets;app/services/recipes/presets" --add-data "%ROOT%\backend\app\services\library\bundled;app/services/library/bundled" --add-data "%ROOT%\backend\skills;skills" --add-data "%ROOT%\THIRD-PARTY-NOTICES.txt;." --collect-submodules app --collect-submodules uvicorn --collect-submodules keyring --copy-metadata keyring --hidden-import gritcode_ptyhost --hidden-import gritcode_mcp --hidden-import winpty --hidden-import app.services.gate_hook --exclude-module tkinter "%ROOT%\backend\gritcode_engine.py" || exit /b 1
if exist "%OUT%" rmdir /s /q "%OUT%"
xcopy /e /i /q /y "%WORK%\dist-engine\gritcode-engine" "%OUT%" >nul || exit /b 1
"%OUT%\gritcode-engine.exe" --selfcheck || exit /b 1
echo [gritcode] engine folder ready: %OUT%
