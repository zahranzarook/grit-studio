@echo off
setlocal EnableExtensions
cd /d "%~dp0.."
set "ROOT=%CD%"
set "CFG="
set "TARGET="
set "EXTRA="
:parse
if "%~1"=="" goto parsed
if /i "%~1"=="--config" goto p_config
if /i "%~1"=="--target" goto p_target
set EXTRA=%EXTRA% %1
shift
goto parse
:p_config
set "CFG=%~2"
shift
shift
goto parse
:p_target
set "TARGET=%~2"
set EXTRA=%EXTRA% --target %~2
shift
shift
goto parse
:parsed
if not defined CFG goto cfgdone
if defined GRITGEN_CALLER_DIR if exist "%GRITGEN_CALLER_DIR%\%CFG%" set "CFG=%GRITGEN_CALLER_DIR%\%CFG%"
if exist "%CFG%" for %%f in ("%CFG%") do set "CFG=%%~ff"
:cfgdone
if exist "%USERPROFILE%\.cargo\bin" set "PATH=%USERPROFILE%\.cargo\bin;%PATH%"
where cargo >nul 2>nul
if errorlevel 1 goto norust
set "TAURI=%ROOT%\frontend\node_modules\.bin\tauri.cmd"
if not exist "%TAURI%" goto notauri
if defined TARGET set "GRITGEN_TARGET=%TARGET%"
call setup\build_frontend.bat
if errorlevel 1 exit /b 1
call setup\freeze_backend.bat
if errorlevel 1 exit /b 1
if not exist src-tauri\icons\icon.ico goto makeicons
if exist src-tauri\icons\icon.icns goto iconsok
:makeicons
if not exist assets\gritgen_icon.png goto noicon
call "%TAURI%" icon assets\gritgen_icon.png
if errorlevel 1 exit /b 1
:iconsok
if defined CFG goto buildcfg
call "%TAURI%" build%EXTRA%
goto built
:buildcfg
call "%TAURI%" build --config "%CFG%"%EXTRA%
:built
if errorlevel 1 exit /b 1
if defined TARGET goto bundlestarget
echo [gritgen] bundles are in src-tauri\target\release\bundle
exit /b 0
:bundlestarget
echo [gritgen] bundles are in src-tauri\target\%TARGET%\release\bundle
exit /b 0

:norust
echo [gritgen] error: Rust is not installed, run gritgen.bat install-desktop
exit /b 1
:notauri
echo [gritgen] error: the Tauri CLI is missing, run gritgen.bat install-desktop
exit /b 1
:noicon
echo [gritgen] error: src-tauri\icons is incomplete and assets\gritgen_icon.png is missing
exit /b 1
