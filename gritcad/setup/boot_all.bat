@echo off
setlocal
cd /d "%~dp0.."
start "GritCAD engine" cmd /k "cd /d %cd% && setup\boot_backend.bat"
start "GritCAD frontend" cmd /k "cd /d %cd% && setup\boot_frontend.bat"
echo [GritCAD] frontend http://localhost:5290 and engine http://127.0.0.1:8290
exit /b 0
