@echo off
setlocal
cd /d "%~dp0"
set "GRITMEMORY_NO_SETUP_OFFER=1"

echo Installing gritmemory
echo.

if exist cli\ if exist core\ goto source
if not exist gritmemory.exe (
  echo There is no gritmemory.exe beside this file.
  goto finish
)
gritmemory.exe setup
goto finish

:source
if not exist target\release\gritmemory-cli.exe (
  echo First, building gritmemory. This takes a few minutes and only happens once.
  echo.
  call gritmemory_oc_install.bat
  if errorlevel 1 (
    echo.
    echo The build did not finish. The messages above say what is missing; install it, then double-click this file again.
    goto finish
  )
)
call gritmemory.bat setup

:finish
echo.
set "ANSWER="
set /p "ANSWER=Press Enter to close. "
exit /b 0
