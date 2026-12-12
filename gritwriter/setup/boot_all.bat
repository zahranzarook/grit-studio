@echo off
setlocal
cd /d "%~dp0.."
if not defined GRITWRITER_ENGINE_PORT set "GRITWRITER_ENGINE_PORT=8210"
set "GRITWRITER_WINDOW_URL=http://localhost:5210"
start "gritwriter engine" cmd /k "cd /d %cd%\backend && boot_backend.bat"
start "gritwriter frontend" cmd /k "cd /d %cd%\frontend && boot_frontend.bat"
echo [gritwriter] frontend http://localhost:5210 and engine http://127.0.0.1:%GRITWRITER_ENGINE_PORT%
echo [gritwriter] open the window from the address the engine prints, with its claim code
