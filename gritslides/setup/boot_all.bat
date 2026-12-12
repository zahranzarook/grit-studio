@echo off
setlocal
cd /d "%~dp0.."
if not defined GRITSLIDES_PORT set "GRITSLIDES_PORT=8197"
if not defined GRITSLIDES_WINDOW_URL set "GRITSLIDES_WINDOW_URL=http://localhost:5197"
start "gritslides backend" cmd /k "cd /d %cd%\backend && boot_backend.bat"
start "gritslides frontend" cmd /k "cd /d %cd%\frontend && boot_frontend.bat"
echo [gritslides] open the window at the address the backend window prints (gritslides window: open ...); backend http://127.0.0.1:%GRITSLIDES_PORT%
