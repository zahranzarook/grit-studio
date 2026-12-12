@echo off
setlocal
cd /d "%~dp0"

set "USERINSTALL=0"
if /i "%~1"=="--user" set "USERINSTALL=1"
if /i "%~1"=="-h" goto usage
if /i "%~1"=="--help" goto usage
if not "%~1"=="" if not "%USERINSTALL%"=="1" goto usage_error

if exist cli\ if exist core\ goto source
set "BUILT=%CD%\gritmemory.exe"
if not exist "%BUILT%" (echo no gritmemory.exe beside this script & exit /b 1)
goto place

:source
where git >nul 2>nul || (echo git is required: https://git-scm.com & exit /b 1)
where cargo >nul 2>nul || (echo Rust 1.90 or newer is required: https://rustup.rs & exit /b 1)

cargo build --release --locked -p gritmemory-cli || exit /b 1
set "TARGET=target"
if defined CARGO_TARGET_DIR set "TARGET=%CARGO_TARGET_DIR%"
set "BUILT=%TARGET%\release\gritmemory-cli.exe"

echo.
echo gritmemory is ready to run from source. Start the service with: gritmemory.bat serve
echo Check it with: gritmemory.bat status
echo Check this computer with: gritmemory.bat doctor

:place
if not "%USERINSTALL%"=="1" goto offer

set "DEST=%LOCALAPPDATA%\Programs\gritmemory"
if not exist "%DEST%" mkdir "%DEST%" || exit /b 1
copy /y "%BUILT%" "%DEST%\gritmemory.exe" >nul || exit /b 1
echo.
echo Installed %DEST%\gritmemory.exe
echo %PATH% | find /i "%DEST%" >nul && (echo %DEST% is already on your PATH, so Claude Code hooks find gritmemory.) || (
  echo %DEST% is not on your PATH yet. Your PATH was not changed. To add it for your account, run this once in PowerShell, then open a new terminal:
  echo   [Environment]::SetEnvironmentVariable^('Path', [Environment]::GetEnvironmentVariable^('Path','User'^) + ';%DEST%', 'User'^)
)
echo Connect a repository with: gritmemory install ^<repo^>
set "SETUPEXE=%DEST%\gritmemory.exe"

:offer
if defined GRITMEMORY_NO_SETUP_OFFER exit /b 0
powershell -NoProfile -Command "if ([Console]::IsInputRedirected) { exit 1 }" 2>nul
if errorlevel 1 exit /b 0
if not defined SETUPEXE set "SETUPEXE=%BUILT%"
echo.
echo Or let gritmemory walk you through everything: "%SETUPEXE%" setup
set "ANSWER="
set /p "ANSWER=Run the guided setup now? [Y/n] "
if not defined ANSWER goto runsetup
setlocal EnableDelayedExpansion
if /i "!ANSWER:~0,1!"=="y" (endlocal & goto runsetup)
endlocal
exit /b 0

:runsetup
"%SETUPEXE%" setup
exit /b %errorlevel%

:usage
echo gritmemory_oc_install.bat           check git and cargo and build the release binary here
echo gritmemory_oc_install.bat --user    also copy the binary to %%LOCALAPPDATA%%\Programs\gritmemory\gritmemory.exe
echo In an unpacked release folder, --user copies gritmemory.exe from beside this script and builds nothing.
exit /b 0

:usage_error
echo unknown option %~1 1>&2
goto usage
