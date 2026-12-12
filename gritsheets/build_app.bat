@echo off
setlocal EnableExtensions
cd /d "%~dp0"
set "OPEN=0"
for %%A in (%*) do (
  if /i "%%~A"=="--open" ( set "OPEN=1" ) else if /i "%%~A"=="--help" ( goto :usage ) else if /i "%%~A"=="-h" ( goto :usage ) else ( call :usage & exit /b 2 )
)

echo.
echo [gritsheets] == checking the tools
where python >nul 2>nul || ( echo [gritsheets] Python 3.12 or newer is needed: https://www.python.org/downloads/ & exit /b 1 )
where node >nul 2>nul || ( echo [gritsheets] Node 20.19 or newer is needed: https://nodejs.org & exit /b 1 )
where cargo >nul 2>nul || ( echo [gritsheets] Rust is needed: https://rustup.rs & exit /b 1 )
rustup target add wasm32-unknown-unknown >nul 2>nul

echo.
echo [gritsheets] == installing the engine and the window
call gritsheets_oc_install.bat || goto :failed

echo.
echo [gritsheets] == installing the desktop packages (PyInstaller, the Tauri command line)
call backend\venv\Scripts\activate.bat || goto :failed
pip install -r backend\requirements_desktop.txt || goto :failed
if not exist frontend\node_modules\.bin\tauri.cmd ( pushd frontend & call npm install & popd )

echo.
echo [gritsheets] == building the window
pushd frontend
call npm run build || ( popd & goto :failed )
popd

echo.
echo [gritsheets] == freezing the engine into the app
call setup\freeze_backend.bat || goto :failed

echo.
echo [gritsheets] == building the desktop app
echo [gritsheets] the first build compiles several hundred Rust crates
call frontend\node_modules\.bin\tauri.cmd build --bundles msi,nsis || goto :failed

echo.
echo [gritsheets] done. The installers are in src-tauri\target\release\bundle (msi and nsis)
if "%OPEN%"=="1" start "" "src-tauri\target\release\bundle"
exit /b 0

:failed
echo.
echo [gritsheets] the build stopped at the step above; fix what it says and run build_app.bat again
exit /b 1

:usage
echo build_app.bat           build the GritSheets desktop app on Windows, start to finish
echo   --open                open the folder with the installers when the build is done
exit /b 0
