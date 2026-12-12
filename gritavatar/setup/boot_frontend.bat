@echo off
setlocal
cd /d "%~dp0..\frontend"
if not exist node_modules ( echo [gritavatar] window packages missing, run gritavatar.bat install & exit /b 1 )
call npm run dev
exit /b %ERRORLEVEL%
