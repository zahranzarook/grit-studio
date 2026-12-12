@echo off
setlocal
cd /d "%~dp0.."
echo [gritcode] installing backend
pushd backend
call oc_install.bat || ( popd & exit /b 1 )
popd
echo [gritcode] installing frontend
pushd frontend
call oc_install.bat || ( popd & exit /b 1 )
popd
echo [gritcode] done. Boot with gritcode.bat
