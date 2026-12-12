@echo off
cd /d "%~dp0"
if /i not "%~1"=="cli" goto boot
shift
if exist bin\gritaccounts.exe (bin\gritaccounts.exe cli %1 %2 %3 %4 %5 %6 %7 %8 %9) else (go run .\cmd\gritaccounts cli %1 %2 %3 %4 %5 %6 %7 %8 %9)
exit /b %errorlevel%
:boot
start "gritaccounts backend" cmd /k "go run .\cmd\gritaccounts"
start "gritaccounts frontend" cmd /k "cd /d web && npm run dev"
echo GritAccounts dev: open http://127.0.0.1:5340 (API on http://127.0.0.1:8340)
