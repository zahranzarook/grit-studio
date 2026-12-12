@echo off
setlocal
cd /d "%~dp0.."
if not defined GRITLAYOUT_WINDOW_URL set "GRITLAYOUT_WINDOW_URL=http://localhost:5196"
start "GritLayout engine" cmd /k "cd /d %cd%\backend && boot_backend.bat"
start "GritLayout frontend" cmd /k "cd /d %cd%\frontend && boot_frontend.bat"
echo [gritlayout] open the window at the address the engine window prints (gritlayout window: open ...); engine http://127.0.0.1:8196
