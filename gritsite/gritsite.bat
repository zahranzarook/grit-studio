@echo off
setlocal
cd /d "%~dp0"
set "GRITSITE_COMMAND=%~1"
if "%GRITSITE_COMMAND%"=="" set "GRITSITE_COMMAND=boot"
if /i "%GRITSITE_COMMAND%"=="install" goto install
if /i "%GRITSITE_COMMAND%"=="install-core" goto core
if /i "%GRITSITE_COMMAND%"=="install-backend" goto backend_install
if /i "%GRITSITE_COMMAND%"=="install-frontend" goto frontend_install
if /i "%GRITSITE_COMMAND%"=="build" goto build
if /i "%GRITSITE_COMMAND%"=="boot" goto boot
if /i "%GRITSITE_COMMAND%"=="dev" goto boot
if /i "%GRITSITE_COMMAND%"=="backend" goto backend
if /i "%GRITSITE_COMMAND%"=="frontend" goto frontend
if /i "%GRITSITE_COMMAND%"=="serve" goto serve
if /i "%GRITSITE_COMMAND%"=="mcp" goto mcp
if /i "%GRITSITE_COMMAND%"=="agents" goto agents
if /i "%GRITSITE_COMMAND%"=="comparisons" goto comparisons
if /i "%GRITSITE_COMMAND%"=="run" goto run
if /i "%GRITSITE_COMMAND%"=="library" goto library
if /i "%GRITSITE_COMMAND%"=="render" goto render
if /i "%GRITSITE_COMMAND%"=="desktop" goto desktop
if /i "%GRITSITE_COMMAND%"=="doctor" goto doctor
if /i "%GRITSITE_COMMAND%"=="test" goto test
if /i "%GRITSITE_COMMAND%"=="help" goto help
if /i "%GRITSITE_COMMAND%"=="--help" goto help
echo [gritsite] unknown command: %GRITSITE_COMMAND%
exit /b 2
:install
call setup\install.bat
exit /b %errorlevel%
:core
call setup\install_core.bat
exit /b %errorlevel%
:backend_install
call setup\install_backend.bat
exit /b %errorlevel%
:frontend_install
call setup\install_frontend.bat
exit /b %errorlevel%
:build
call setup\build.bat
exit /b %errorlevel%
:boot
call setup\boot.bat
exit /b %errorlevel%
:backend
call setup\boot_backend.bat
exit /b %errorlevel%
:frontend
call setup\boot_frontend.bat
exit /b %errorlevel%
:serve
call setup\serve.bat
exit /b %errorlevel%
:mcp
backend\venv\Scripts\python.exe setup\mcp_stdio.py
exit /b %errorlevel%
:agents
backend\venv\Scripts\python.exe setup\agents.py %2 %3 %4 %5
exit /b %errorlevel%
:comparisons
backend\venv\Scripts\python.exe setup\comparisons.py %2 %3 %4 %5
exit /b %errorlevel%
:run
backend\venv\Scripts\python.exe setup\run.py %2 %3 %4 %5 %6 %7 %8 %9
exit /b %errorlevel%
:library
backend\venv\Scripts\python.exe setup\library_tool.py %2 %3 %4 %5 %6 %7 %8 %9
exit /b %errorlevel%
:render
if not exist native\crates\gritsite-render\target\release\gritsite-render.exe cargo build --release --manifest-path native\crates\gritsite-render\Cargo.toml
native\crates\gritsite-render\target\release\gritsite-render.exe %2 %3 %4 %5 %6 %7 %8 %9
exit /b %errorlevel%
:desktop
if not exist frontend\dist\index.html (echo [gritsite] run gritsite.bat build first & exit /b 1)
set GRITSITE_ROOT=%CD%
cargo run --manifest-path src-tauri\Cargo.toml
exit /b %errorlevel%
:doctor
call setup\doctor.bat
exit /b %errorlevel%
:test
call setup\test.bat %2 %3 %4 %5 %6 %7 %8 %9
exit /b %errorlevel%
:help
echo gritsite: install, install-core, install-backend, install-frontend, boot, backend, frontend, build, serve, mcp, agents sync, agents install, comparisons status, comparisons build, comparisons embed, run, library check/build/list/insert/preset/starter, render, desktop, doctor, test [unit^|engine^|native]
exit /b 0
