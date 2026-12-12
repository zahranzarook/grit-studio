@echo off
setlocal
cd /d "%~dp0.."
echo [gritvector] installing the engine service
pushd backend
call oc_install.bat || ( popd & exit /b 1 )
popd
echo [gritvector] installing the frontend
pushd frontend
call oc_install.bat || ( popd & exit /b 1 )
popd
echo [gritvector] done. Boot with gritvector.bat
