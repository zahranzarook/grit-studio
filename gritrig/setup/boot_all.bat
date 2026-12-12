@echo off
setlocal
cd /d "%~dp0.."
if "%FRG_WINDOW_TOKEN%"=="" for /f %%i in ('powershell -NoProfile -Command "([guid]::NewGuid().ToString('N') + [guid]::NewGuid().ToString('N'))"') do set "FRG_WINDOW_TOKEN=%%i"
start "gritrig backend" cmd /c "cd backend && boot_backend.bat"
cd frontend
call boot_frontend.bat
