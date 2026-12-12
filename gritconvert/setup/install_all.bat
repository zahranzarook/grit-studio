@echo off
setlocal
cd /d "%~dp0.."
echo [gritconvert] installing backend
call setup\install_backend.bat || exit /b 1
echo [gritconvert] installing frontend
call setup\install_frontend.bat || exit /b 1
echo [gritconvert] done. Boot with gritconvert.bat
