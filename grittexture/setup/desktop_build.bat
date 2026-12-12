@echo off
setlocal
cd /d "%~dp0.."
if not exist backend\venv\Scripts\activate.bat (echo [grittexture] error: service venv missing, run grittexture.bat install 1>&2 & exit /b 1)
if not exist frontend\node_modules\.bin\tauri.cmd (echo [grittexture] error: the Tauri command line is missing, run grittexture.bat install-desktop 1>&2 & exit /b 1)
echo [grittexture] == building the WebGPU engine (Rust to WebAssembly)
call grittexture.bat engine
if errorlevel 1 exit /b 1
echo [grittexture] == building the editor
pushd frontend
call npm run build
if errorlevel 1 (popd & exit /b 1)
popd
echo [grittexture] == freezing the service into the app's sidecar
call grittexture.bat freeze
if errorlevel 1 exit /b 1
set TRIPLE=
for /f "tokens=2" %%t in ('rustc -vV ^| findstr host') do set TRIPLE=%%t
if not exist "src-tauri\binaries\grittexture-engine-%TRIPLE%.exe" (echo [grittexture] error: src-tauri\binaries\grittexture-engine-%TRIPLE%.exe is missing after the freeze 1>&2 & exit /b 1)
echo [grittexture] == building the desktop app (the first build compiles several hundred Rust crates)
call frontend\node_modules\.bin\tauri.cmd build %*
if errorlevel 1 (echo [grittexture] error: tauri build failed 1>&2 & exit /b 1)
echo [grittexture] installers: src-tauri\target\release\bundle
exit /b 0
