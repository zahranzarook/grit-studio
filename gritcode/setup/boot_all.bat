@echo off
setlocal
cd /d "%~dp0.."
start "gritcode backend" cmd /k "cd /d %cd%\backend && boot_backend.bat"
start "gritcode frontend" cmd /k "cd /d %cd%\frontend && boot_frontend.bat"
echo [gritcode] frontend http://localhost:5650 and backend http://127.0.0.1:5655
