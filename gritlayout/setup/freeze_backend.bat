@echo off
setlocal enabledelayedexpansion
set "ROOT=%~dp0.."
if not exist "%ROOT%\backend\venv\Scripts\activate.bat" ( echo [gritlayout] engine venv missing, run gritlayout.bat install & exit /b 1 )
call "%ROOT%\backend\venv\Scripts\activate.bat"
python -c "import PyInstaller" 2>nul || ( echo [gritlayout] PyInstaller missing, run gritlayout.bat install-desktop & exit /b 1 )
for /f "tokens=2" %%t in ('rustc -vV ^| findstr /b "host:"') do set "TRIPLE=%%t"
if "%TRIPLE%"=="" ( echo [gritlayout] rustc not found; install Rust from https://rustup.rs & exit /b 1 )
if not exist "%ROOT%\native\target\release\gritlayout-core.exe" call "%ROOT%\setup\install_core.bat" || exit /b 1
if not exist "%ROOT%\frontend\dist\index.html" call "%ROOT%\setup\build_frontend.bat" || exit /b 1
if not exist "%ROOT%\backend\app\fonts\fonts.json" call "%ROOT%\setup\install_fonts.bat"
cd /d "%ROOT%\backend"
set "DATA=--add-data "%ROOT%\frontend\dist;frontend_dist" --add-data "%ROOT%\backend\app\templates\library;templates/library" --add-data "%ROOT%\backend\app\assets;app/assets" --add-data "%ROOT%\backend\app\demos;app/demos" --add-data "%ROOT%\THIRD-PARTY-NOTICES.txt;.""
if exist "%ROOT%\backend\app\fonts" set "DATA=!DATA! --add-data "%ROOT%\backend\app\fonts;fonts""
set "WINDOW=--noconsole"
if "%GRITLAYOUT_ENGINE_WINDOWED%"=="0" set "WINDOW="
if exist build\pyinstaller rmdir /s /q build\pyinstaller
if exist dist-engine rmdir /s /q dist-engine
pyinstaller --noconfirm --clean --onefile --name gritlayout-engine !WINDOW! --distpath dist-engine --workpath build\pyinstaller --specpath build\pyinstaller !DATA! --collect-submodules app --collect-submodules uvicorn --collect-submodules keyring --collect-all pypdfium2 --collect-all pypdfium2_raw --collect-all ezdxf --hidden-import docx --hidden-import openpyxl --hidden-import striprtf "%ROOT%\backend\gritlayout_engine.py" || exit /b 1
if not exist "%ROOT%\src-tauri\binaries" mkdir "%ROOT%\src-tauri\binaries"
copy /y "dist-engine\gritlayout-engine.exe" "%ROOT%\src-tauri\binaries\gritlayout-engine-%TRIPLE%.exe" >nul || exit /b 1
copy /y "%ROOT%\native\target\release\gritlayout-core.exe" "%ROOT%\src-tauri\binaries\gritlayout-core-%TRIPLE%.exe" >nul || exit /b 1
"%ROOT%\src-tauri\binaries\gritlayout-engine-%TRIPLE%.exe" --selfcheck || exit /b 1
echo [gritlayout] sidecars ready in src-tauri\binaries
