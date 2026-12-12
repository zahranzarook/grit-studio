@echo off
setlocal
cd /d "%~dp0.."
set "GRITRAW_WINDOW_URL=http://localhost:5390"
start "gritraw engine" cmd /k "cd /d %cd%\backend && boot_backend.bat"
start "gritraw frontend" cmd /k "cd /d %cd%\frontend && boot_frontend.bat"
echo [gritraw] frontend http://localhost:5390 and engine http://127.0.0.1:8390
echo [gritraw] open the address the engine window prints (gritraw window: open ...)
