@echo off
setlocal
cd /d "%~dp0.."
if not defined GRITANIMATE_PORT set "GRITANIMATE_PORT=9494"
if not defined GRITANIMATE_WINDOW_URL set "GRITANIMATE_WINDOW_URL=http://localhost:5194"
start "gritanimate backend" cmd /k "%cd%\backend\boot_backend.bat"
start "gritanimate frontend" cmd /k "%cd%\frontend\boot_frontend.bat"
echo [gritanimate] open the window at the address the backend window prints (gritanimate window: open ...); backend http://127.0.0.1:%GRITANIMATE_PORT%
