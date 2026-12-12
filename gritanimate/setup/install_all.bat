@echo off
setlocal
cd /d "%~dp0.."
set "ROOT=%cd%"
echo [gritanimate] installing backend
call "%ROOT%\backend\oc_install.bat" || exit /b 1
echo [gritanimate] installing frontend
call "%ROOT%\frontend\oc_install.bat" || exit /b 1
echo [gritanimate] done. Boot with gritanimate.bat
