@echo off
setlocal
cd /d "%~dp0.."
if not defined GRITVECTOR_WINDOW_URL set "GRITVECTOR_WINDOW_URL=http://localhost:5230"
start "gritvector engine" cmd /k "cd /d %cd%\backend && boot_backend.bat"
start "gritvector frontend" cmd /k "cd /d %cd%\frontend && boot_frontend.bat"
echo [gritvector] open the window at the address the engine window prints (gritvector window: open ...); engine http://127.0.0.1:8230
