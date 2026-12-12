@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0.."
set "ROOT=%CD%"

set "SUMS=1"
:args
if "%~1"=="" goto args_done
if /i "%~1"=="--no-sums" (
  set "SUMS=0"
  shift
  goto args
)
if /i "%~1"=="-h" goto usage
if /i "%~1"=="--help" goto usage
call :usage 1>&2
exit /b 2
:args_done

where cargo >nul 2>nul || (echo [gritmemory] Rust 1.90 or newer is required: https://rustup.rs & exit /b 1)

set "VERSION="
for /f "tokens=3 delims= " %%v in ('findstr /b /c:"version = " Cargo.toml') do if not defined VERSION set "VERSION=%%v"
if not defined VERSION (echo [gritmemory] no workspace version found in Cargo.toml & exit /b 1)
set "VERSION=%VERSION:"=%"

set "ARCH=x86_64"
if /i "%PROCESSOR_ARCHITECTURE%"=="ARM64" set "ARCH=aarch64"
set "NAME=gritmemory-v%VERSION%-windows-%ARCH%"

echo [gritmemory] building gritmemory-cli v%VERSION% for windows-%ARCH%
cargo build --release --locked -p gritmemory-cli || exit /b 1

set "TARGET=target"
if defined CARGO_TARGET_DIR set "TARGET=%CARGO_TARGET_DIR%"
if not exist "%TARGET%\release\gritmemory-cli.exe" (echo [gritmemory] the release binary is missing at %TARGET%\release\gritmemory-cli.exe & exit /b 1)

set "DIST=%ROOT%\dist"
if defined GRITMEMORY_DIST_DIR set "DIST=%GRITMEMORY_DIST_DIR%"
set "STAGE=%DIST%\%NAME%"
if exist "%STAGE%" rmdir /s /q "%STAGE%"
if exist "%DIST%\%NAME%.zip" del /q "%DIST%\%NAME%.zip"
if exist "%DIST%\%NAME%.zip.sha256" del /q "%DIST%\%NAME%.zip.sha256"
mkdir "%STAGE%\plugin" "%STAGE%\data" || exit /b 1

copy /y "%TARGET%\release\gritmemory-cli.exe" "%STAGE%\gritmemory.exe" >nul || exit /b 1
copy /y LICENSE "%STAGE%\" >nul || exit /b 1
copy /y NOTICE.md "%STAGE%\" >nul || exit /b 1
copy /y THIRD-PARTY-NOTICES.txt "%STAGE%\" >nul || exit /b 1
copy /y README.md "%STAGE%\" >nul || exit /b 1
copy /y gritmemory_oc_install.bat "%STAGE%\" >nul || exit /b 1
copy /y "Install gritmemory.bat" "%STAGE%\" >nul || exit /b 1
xcopy /e /i /q /y plugin\gritmemory "%STAGE%\plugin\gritmemory" >nul || exit /b 1
xcopy /e /i /q /y data "%STAGE%\data" >nul || exit /b 1

if "%SUMS%"=="0" goto pack
powershell -NoProfile -Command "$s='%STAGE%'; Get-ChildItem -Recurse -File $s | Where-Object { $_.Name -ne 'SHA256SUMS' } | Sort-Object FullName | ForEach-Object { (Get-FileHash -Algorithm SHA256 $_.FullName).Hash.ToLower() + '  ' + $_.FullName.Substring($s.Length + 1).Replace('\','/') } | Set-Content -Encoding ascii (Join-Path $s 'SHA256SUMS')" || exit /b 1
:pack
powershell -NoProfile -Command "Compress-Archive -Path '%STAGE%' -DestinationPath '%DIST%\%NAME%.zip' -Force" || exit /b 1
if "%SUMS%"=="0" goto packed
powershell -NoProfile -Command "$h=(Get-FileHash -Algorithm SHA256 '%DIST%\%NAME%.zip').Hash.ToLower(); Set-Content -Encoding ascii '%DIST%\%NAME%.zip.sha256' ($h + '  %NAME%.zip')" || exit /b 1
:packed

echo [gritmemory] staged %STAGE%
echo [gritmemory] archive %DIST%\%NAME%.zip
if "%SUMS%"=="0" echo [gritmemory] no checksum files written ^(--no-sums^)
exit /b 0

:usage
echo setup\build_release.bat     build the release binary and stage dist\gritmemory-vX.Y.Z-windows-ARCH\ and its .zip
echo   --no-sums                 write no SHA256SUMS inside the folder and no .zip.sha256 beside the .zip, for a build
echo                             whose .exe is signed after packing; the stand-alone run writes both
echo   GRITMEMORY_DIST_DIR=DIR     stage somewhere other than .\dist
echo   CARGO_TARGET_DIR=DIR      build somewhere other than .\target
echo On macOS and Linux run setup/build_release. The version is the workspace version in Cargo.toml.
exit /b 0
