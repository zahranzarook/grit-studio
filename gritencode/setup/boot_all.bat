@echo off
setlocal
cd /d "%~dp0.."
start "gritencode engine" cmd /k "cd /d %cd%\backend && boot_backend.bat"
start "gritencode interface" cmd /k "cd /d %cd%\frontend && boot_frontend.bat"
echo [gritencode] interface http://localhost:5270 and engine http://127.0.0.1:8270
