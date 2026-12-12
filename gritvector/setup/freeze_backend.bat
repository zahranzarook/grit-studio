@echo off
setlocal
cd /d "%~dp0.."
set "ROOT=%cd%"
if not exist backend\venv\Scripts\activate.bat ( echo [gritvector] engine venv missing, run gritvector.bat install & exit /b 1 )
call backend\venv\Scripts\activate.bat
python -c "import PyInstaller" >nul 2>nul || ( echo [gritvector] PyInstaller missing, run gritvector.bat install-desktop & exit /b 1 )
if defined GRITVECTOR_TARGET ( set "TRIPLE=%GRITVECTOR_TARGET%" ) else ( for /f "tokens=2" %%t in ('rustc -vV ^| findstr /b "host:"') do set "TRIPLE=%%t" )
if not defined TRIPLE ( echo [gritvector] rustc not found, install Rust or set GRITVECTOR_TARGET & exit /b 1 )
if not exist frontend\dist\index.html call setup\build_frontend.bat
cd backend
if exist build\pyinstaller rmdir /s /q build\pyinstaller
if exist dist-engine rmdir /s /q dist-engine
set "WINDOWED=--noconsole"
if "%GRITVECTOR_ENGINE_WINDOWED%"=="0" set "WINDOWED="
pyinstaller --noconfirm --clean --onefile %WINDOWED% --name gritvector-engine --distpath dist-engine --workpath build\pyinstaller --specpath build\pyinstaller --add-data "%ROOT%\frontend\dist;frontend_dist" --add-data "%ROOT%\THIRD-PARTY-NOTICES.txt;." --collect-submodules app --collect-submodules uvicorn --collect-submodules keyring --collect-data spellchecker --collect-submodules fontTools "%ROOT%\backend\gritvector_engine.py" || exit /b 1
if not exist "%ROOT%\src-tauri\binaries" mkdir "%ROOT%\src-tauri\binaries"
copy /y dist-engine\gritvector-engine.exe "%ROOT%\src-tauri\binaries\gritvector-engine-%TRIPLE%.exe" >nul
"%ROOT%\src-tauri\binaries\gritvector-engine-%TRIPLE%.exe" --selfcheck
