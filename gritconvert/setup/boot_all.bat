@echo off
setlocal
cd /d "%~dp0.."
if not defined GRITCONVERT_PORT set "GRITCONVERT_PORT=8360"
start "gritconvert engine" cmd /k "cd /d %cd%\setup && boot_backend.bat"
start "gritconvert frontend" cmd /k "cd /d %cd%\setup && boot_frontend.bat"
echo [gritconvert] frontend http://127.0.0.1:5360 and engine http://127.0.0.1:%GRITCONVERT_PORT%
