@echo off
setlocal
cd /d "%~dp0.."
start "gritfx engine" cmd /k "cd /d %cd%\backend && boot_backend.bat"
start "gritfx interface" cmd /k "cd /d %cd%\frontend && boot_frontend.bat"
echo [gritfx] interface http://localhost:5250 and engine http://127.0.0.1:8250
