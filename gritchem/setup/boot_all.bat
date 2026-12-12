@echo off
setlocal
cd /d "%~dp0.."
if not defined GRITCHEM_PORT set "GRITCHEM_PORT=8220"
if not defined GRITCHEM_WINDOW_URL set "GRITCHEM_WINDOW_URL=http://localhost:5220"
start "gritchem backend" cmd /k "cd /d %cd%\backend && boot_backend.bat"
start "gritchem frontend" cmd /k "cd /d %cd%\frontend && boot_frontend.bat"
echo [gritchem] open the window address the backend window prints; backend http://127.0.0.1:%GRITCHEM_PORT%
