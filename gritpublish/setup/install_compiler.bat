@echo off
setlocal
cd /d "%~dp0..\vendor\gritsite-native"
if errorlevel 1 ( echo [gritpublish] vendor\gritsite-native is missing & exit /b 1 )
set "PYEXE=python"
if exist "%~dp0..\backend\venv\Scripts\python.exe" set "PYEXE=%~dp0..\backend\venv\Scripts\python.exe"
"%PYEXE%" "%~dp0vendor_check.py" --check
if errorlevel 1 ( echo [gritpublish] the vendored crates are out of step ^(see above^); nothing was built & exit /b 1 )
where cargo >nul 2>nul || ( echo [gritpublish] cargo is missing. Install Rust from https://rustup.rs and run setup\install_compiler.bat again & exit /b 1 )
echo [gritpublish] building gritsite-core (the first build takes a few minutes)
cargo build --release --locked -p gritsite-core
if errorlevel 1 exit /b 1
if not exist "%~dp0..\backend\bin" mkdir "%~dp0..\backend\bin"
copy /y target\release\gritsite-core.exe "%~dp0..\backend\bin\gritsite-core.exe" >nul
if errorlevel 1 exit /b 1
echo [gritpublish] gritsite-core ready: backend\bin\gritsite-core.exe
