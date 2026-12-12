@echo off
cd /d "%~dp0"
echo Installing GritCode. This can take a few minutes.
echo.
call gritcode_oc_install.bat
if errorlevel 1 (
  echo.
  echo The install stopped. Read the message above, fix it, and run this file again.
) else (
  echo.
  echo GritCode is installed. Start it any time with gritcode.bat in this folder.
)
echo.
pause
