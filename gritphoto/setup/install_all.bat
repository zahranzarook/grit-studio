@echo off
setlocal
cd /d "%~dp0.."
set "LITE=0"
if /i "%~1"=="--lite" set "LITE=1"
echo [gritphoto] installing backend
pushd backend
call oc_install.bat || ( popd & exit /b 1 )
popd
if "%LITE%"=="1" ( echo [gritphoto] skipping the ML extra, Remove Background uses the lightweight engine ) else ( call setup\install_ml.bat || echo [gritphoto] ML extra did not install, retry with gritphoto.bat install-ml )
echo [gritphoto] installing frontend
pushd frontend
call oc_install.bat || ( popd & exit /b 1 )
popd
echo [gritphoto] done. Boot with gritphoto.bat
