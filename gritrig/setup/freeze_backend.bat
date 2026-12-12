@echo off
setlocal
cd /d "%~dp0.."
set "ROOT=%CD%"
if not exist backend\venv\Scripts\activate.bat ( echo [gritrig] backend venv missing, run gritrig.bat install & exit /b 1 )
call backend\venv\Scripts\activate.bat
python -c "import PyInstaller" >nul 2>nul || ( echo [gritrig] PyInstaller missing, run gritrig.bat install-desktop & exit /b 1 )
for /f "tokens=2" %%T in ('rustc -vV ^| findstr /b "host:"') do set "TRIPLE=%%T"
if defined FRG_TARGET set "TRIPLE=%FRG_TARGET%"
if not defined TRIPLE ( echo [gritrig] rustc not found, install Rust or set FRG_TARGET & exit /b 1 )
if not exist frontend\dist\index.html call setup\build_frontend.bat || exit /b 1
pushd backend
python -c "import frg_engine, app; assert frg_engine.version() == app.__version__" >nul 2>nul || ( popd & call setup\engine_build.bat || exit /b 1 & pushd backend )
if exist build\pyinstaller rmdir /s /q build\pyinstaller
if exist dist-engine rmdir /s /q dist-engine
pyinstaller --noconfirm --clean --onefile --console --name gritrig-engine --distpath dist-engine --workpath build\pyinstaller --specpath build\pyinstaller --add-data "%ROOT%\frontend\dist;frontend_dist" --add-data "%ROOT%\assets\clips;clips" --add-data "%ROOT%\backend\app\usd;app\usd" --add-data "%ROOT%\backend\adapters;adapters" --add-data "%ROOT%\THIRD-PARTY-NOTICES.txt;." --collect-submodules app --collect-submodules uvicorn --collect-all frg_engine --collect-submodules keyring --copy-metadata keyring --hidden-import keyring.backends.Windows --hidden-import keyring.backends.chainer --hidden-import win32ctypes.core --hidden-import win32ctypes.pywin32 "%ROOT%\backend\gritrig_engine.py" || ( popd & exit /b 1 )
popd
if not exist src-tauri\binaries mkdir src-tauri\binaries
copy /y backend\dist-engine\gritrig-engine.exe "src-tauri\binaries\gritrig-engine-%TRIPLE%.exe" >nul || exit /b 1
"src-tauri\binaries\gritrig-engine-%TRIPLE%.exe" --selfcheck || exit /b 1
echo [gritrig] sidecar ready: src-tauri\binaries\gritrig-engine-%TRIPLE%.exe
