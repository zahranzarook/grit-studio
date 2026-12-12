@echo off
setlocal
cd /d "%~dp0.."
set "ROOT=%cd%"
if not exist backend\venv\Scripts\activate.bat ( echo [gritencode] engine venv missing, run gritencode.bat install & exit /b 1 )
call backend\venv\Scripts\activate.bat
python -c "import PyInstaller" >nul 2>nul || ( echo [gritencode] PyInstaller missing, run gritencode.bat install-desktop & exit /b 1 )
python -c "import fe_core" >nul 2>nul || ( echo [gritencode] the encoding engine is not built, run gritencode.bat install-native & exit /b 1 )
if defined GRITENCODE_TARGET ( set "TRIPLE=%GRITENCODE_TARGET%" ) else ( for /f "tokens=2" %%t in ('rustc -vV ^| findstr /b "host:"') do set "TRIPLE=%%t" )
if not defined TRIPLE ( echo [gritencode] rustc not found, install Rust or set GRITENCODE_TARGET & exit /b 1 )
if not exist frontend\dist\index.html call setup\build_frontend.bat
set "CONSOLE="
if not "%GRITENCODE_ENGINE_WINDOWED%"=="0" set "CONSOLE=--noconsole"
cd backend
if exist build\pyinstaller rmdir /s /q build\pyinstaller
if exist dist-engine rmdir /s /q dist-engine
pyinstaller --noconfirm --clean --onefile %CONSOLE% --name gritencode-engine --distpath dist-engine --workpath build\pyinstaller --specpath build\pyinstaller --add-data "%ROOT%\frontend\dist;frontend_dist" --add-data "%ROOT%\backend\app\agent\templates;agent_templates" --add-data "%ROOT%\.claude\skills;skills" --add-data "%ROOT%\backend\app\resources;resources" --add-data "%ROOT%\src-tauri\binaries\ffmpeg-licence.json;." --add-data "%ROOT%\THIRD-PARTY-NOTICES.txt;." --collect-all fe_core --collect-submodules app --collect-submodules uvicorn --collect-submodules keyring --collect-submodules winpty "%ROOT%\backend\gritencode_engine.py" || exit /b 1
if not exist "%ROOT%\src-tauri\binaries" mkdir "%ROOT%\src-tauri\binaries"
copy /y dist-engine\gritencode-engine.exe "%ROOT%\src-tauri\binaries\gritencode-engine-%TRIPLE%.exe" >nul
"%ROOT%\src-tauri\binaries\gritencode-engine-%TRIPLE%.exe" --selfcheck
