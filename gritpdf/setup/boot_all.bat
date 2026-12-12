@echo off
setlocal
cd /d "%~dp0.."
if not defined GRITPDF_PORT set "GRITPDF_PORT=8198"
if not defined GRITPDF_WINDOW_URL set "GRITPDF_WINDOW_URL=http://localhost:5198"
start "gritpdf backend" cmd /k "cd /d %cd%\backend && boot_backend.bat"
start "gritpdf frontend" cmd /k "cd /d %cd%\frontend && boot_frontend.bat"
echo [gritpdf] open the window at the address the backend window prints (gritpdf window: open ...); backend http://127.0.0.1:%GRITPDF_PORT%
