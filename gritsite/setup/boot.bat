@echo off
cd /d "%~dp0.."
if not exist native\target\release\gritsite-core.exe (echo [gritsite] run gritsite.bat install-core first & exit /b 1)
start "gritsite API" cmd /k call setup\boot_backend.bat
start "gritsite editor" cmd /k call setup\boot_frontend.bat
echo [gritsite] editor http://localhost:5240; API http://127.0.0.1:8240
