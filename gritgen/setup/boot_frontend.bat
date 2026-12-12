@echo off
setlocal EnableExtensions
title gritgen frontend
cd /d "%~dp0..\frontend"
if not exist node_modules goto nodeps
call npm run dev
exit /b %errorlevel%

:nodeps
echo [gritgen] error: frontend dependencies missing, run gritgen.bat install
exit /b 1
