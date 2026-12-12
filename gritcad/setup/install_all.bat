@echo off
setlocal
cd /d "%~dp0.."
set "LITE=0"
if /i "%~1"=="--lite" set "LITE=1"
echo [GritCAD] installing engine
call setup\install_backend.bat || exit /b 1
if "%LITE%"=="1" (
  echo [GritCAD] skipping the kernel dev venv, 2D features work without it
) else (
  call setup\install_kernel.bat || echo [GritCAD] kernel did not install, retry with GritCAD.bat install-kernel
  call setup\install_mesher.bat || echo [GritCAD] mesher did not install, retry with GritCAD.bat install-mesher
)
echo [GritCAD] installing frontend
call setup\install_frontend.bat || exit /b 1
echo [GritCAD] done. Boot with GritCAD.bat
exit /b 0
