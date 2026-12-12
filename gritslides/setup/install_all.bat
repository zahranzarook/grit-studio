@echo off
setlocal
cd /d "%~dp0.."
echo [gritslides] installing backend
pushd backend
call oc_install.bat %* || ( popd & exit /b 1 )
popd
echo [gritslides] installing frontend
pushd frontend
call oc_install.bat %* || ( popd & exit /b 1 )
popd
echo [gritslides] done. Boot with gritslides.bat
