@echo off
setlocal
cd /d "%~dp0.."
set "ROOT=%cd%"
if not exist backend\venv\Scripts\activate.bat ( echo [gritchem] backend venv missing, run gritchem.bat install & exit /b 1 )
call backend\venv\Scripts\activate.bat
python -c "import PyInstaller" >nul 2>nul || ( echo [gritchem] PyInstaller missing, run gritchem.bat install-desktop & exit /b 1 )
set "TRIPLE="
if defined GRITCHEM_TARGET ( set "TRIPLE=%GRITCHEM_TARGET%" ) else ( for /f "tokens=2" %%t in ('rustc -vV 2^>nul ^| findstr /b "host:"') do set "TRIPLE=%%t" )
if not defined TRIPLE ( echo [gritchem] rustc not found, install Rust or set GRITCHEM_TARGET & exit /b 1 )
if not exist frontend\dist\index.html ( call setup\build_frontend.bat || exit /b 1 )
if not exist THIRD-PARTY-NOTICES.txt ( echo [gritchem] THIRD-PARTY-NOTICES.txt missing, run python setup\notices.py & exit /b 1 )
set "FONTS="
if exist "%ROOT%\backend\app\fonts" set FONTS=--add-data "%ROOT%\backend\app\fonts;fonts"
set "WINDOWED=--noconsole"
if "%GRITCHEM_ENGINE_WINDOWED%"=="0" set "WINDOWED="
cd backend
if exist build\pyinstaller rmdir /s /q build\pyinstaller
if exist dist-engine rmdir /s /q dist-engine
pyinstaller --noconfirm --clean --onefile %WINDOWED% --name gritchem-engine --distpath dist-engine --workpath build\pyinstaller --specpath build\pyinstaller --add-data "%ROOT%\frontend\dist;frontend_dist" --add-data "%ROOT%\THIRD-PARTY-NOTICES.txt;." --add-data "%ROOT%\backend\app\data\templates;templates" --add-data "%ROOT%\backend\app\data;app\data" --collect-submodules app --collect-submodules uvicorn --collect-all rdkit --collect-all indigo --collect-submodules fontTools %FONTS% "%ROOT%\backend\gritchem_engine.py" || exit /b 1
if not exist "%ROOT%\src-tauri\binaries" mkdir "%ROOT%\src-tauri\binaries"
copy /y dist-engine\gritchem-engine.exe "%ROOT%\src-tauri\binaries\gritchem-engine-%TRIPLE%.exe" >nul || exit /b 1
"%ROOT%\src-tauri\binaries\gritchem-engine-%TRIPLE%.exe" --selfcheck || exit /b 1
echo [gritchem] sidecar ready: %ROOT%\src-tauri\binaries\gritchem-engine-%TRIPLE%.exe
