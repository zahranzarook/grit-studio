@echo off
setlocal
cd /d "%~dp0..\frontend"
if not exist node_modules ( echo [gritconvert] frontend dependencies missing, run gritconvert.bat install & exit /b 1 )
if not defined GRITCONVERT_PORT set "GRITCONVERT_PORT=8360"
call npm run dev
