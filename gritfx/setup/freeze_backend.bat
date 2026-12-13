@echo off
setlocal
cd /d "%~dp0.."
set "ROOT=%cd%"
if not exist backend\venv\Scripts\activate.bat ( echo [gritfx] engine venv missing, run gritfx.bat install & exit /b 1 )
call backend\venv\Scripts\activate.bat
python -c "import PyInstaller" >nul 2>nul || ( echo [gritfx] PyInstaller missing, run gritfx.bat install-desktop & exit /b 1 )
python -c "import fvx_core" >nul 2>nul || ( echo [gritfx] the compositing engine is not built, run gritfx.bat install-native & exit /b 1 )
if defined GRITFX_TARGET ( set "TRIPLE=%GRITFX_TARGET%" ) else ( for /f "tokens=2" %%t in ('rustc -vV ^| findstr /b "host:"') do set "TRIPLE=%%t" )
if not defined TRIPLE ( echo [gritfx] rustc not found, install Rust or set GRITFX_TARGET & exit /b 1 )
if not exist frontend\dist\index.html call setup\build_frontend.bat
cd backend
if exist build\pyinstaller rmdir /s /q build\pyinstaller
if exist dist-engine rmdir /s /q dist-engine
set "FX_CONSOLE="
if not "%GRITFX_ENGINE_WINDOWED%"=="0" set "FX_CONSOLE=--noconsole"
pyinstaller --noconfirm --clean --onefile %FX_CONSOLE% --name gritfx-engine --distpath dist-engine --workpath build\pyinstaller --specpath build\pyinstaller --add-data "%ROOT%\frontend\dist;frontend_dist" --add-data "%ROOT%\backend\app\agent\templates;agent_templates" --add-data "%ROOT%\.claude\skills;skills" --add-data "%ROOT%\presets;presets" --add-data "%ROOT%\python;python_sdk" --add-data "%ROOT%\THIRD-PARTY-NOTICES.txt;." --collect-all fvx_core --collect-submodules app --collect-submodules uvicorn --collect-submodules winpty --collect-submodules keyring "%ROOT%\backend\gritfx_engine.py" || exit /b 1
if not exist "%ROOT%\src-tauri\binaries" mkdir "%ROOT%\src-tauri\binaries"
copy /y dist-engine\gritfx-engine.exe "%ROOT%\src-tauri\binaries\gritfx-engine-%TRIPLE%.exe" >nul || exit /b 1
"%ROOT%\src-tauri\binaries\gritfx-engine-%TRIPLE%.exe" --selfcheck || exit /b 1
