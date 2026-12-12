@echo off
setlocal
cd /d "%~dp0.."
set "OPT=%~1"
if defined OPT if /i not "%OPT%"=="--lite" ( echo [gritbricks] error: the only option of install is --lite, not %OPT% 1>&2 & exit /b 1 )
echo [gritbricks] installing engine
call setup\install_backend.bat || exit /b 1
echo [gritbricks] installing frontend
call setup\install_frontend.bat || exit /b 1
echo [gritbricks] done. Boot with gritbricks.bat
exit /b 0
