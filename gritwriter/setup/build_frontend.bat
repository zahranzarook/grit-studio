@echo off
setlocal
cd /d "%~dp0..\frontend"
if not exist node_modules ( echo [gritwriter] frontend packages missing, run gritwriter.bat install & exit /b 1 )
call npm run build || exit /b 1
echo [gritwriter] window built into frontend\dist
