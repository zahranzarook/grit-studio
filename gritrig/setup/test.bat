@echo off
setlocal
set "LAYER=%~1"
if "%LAYER%"=="" set "LAYER=all"
if /i "%LAYER%"=="interface" goto :interface
if /i "%LAYER%"=="engine" goto :engine
if /i "%LAYER%"=="native" goto :native
if /i "%LAYER%"=="all" goto :all
echo [gritrig] error: unknown layer: %LAYER% (interface, engine, native, or nothing for all three)
exit /b 2

:all
call :interface || exit /b 1
call :engine || exit /b 1
call :native || exit /b 1
exit /b 0

:interface
echo [gritrig] interface tests (vitest)
pushd "%~dp0..\frontend"
call npx vitest run
set "RC=%errorlevel%"
popd
exit /b %RC%

:engine
set "FRG_VPY=%~dp0..\backend\venv\Scripts\python.exe"
if not exist "%FRG_VPY%" (
  echo [gritrig] error: backend venv missing, run gritrig.bat install
  exit /b 1
)
"%FRG_VPY%" -c "import pytest, httpx" 2>nul || "%FRG_VPY%" -m pip install -q -r "%~dp0..\backend\requirements-test.txt" || exit /b 1
echo [gritrig] engine tests (pytest)
pushd "%~dp0..\backend"
"%FRG_VPY%" -m pytest
set "RC=%errorlevel%"
popd
exit /b %RC%

:native
where cargo >nul 2>nul || ( echo [gritrig] error: cargo not found, install Rust from https://rustup.rs & exit /b 1 )
echo [gritrig] native tests (cargo test)
pushd "%~dp0..\native"
cargo test --workspace --locked
set "RC=%errorlevel%"
popd
exit /b %RC%
