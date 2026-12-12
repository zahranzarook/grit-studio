@echo off
setlocal
cd /d "%~dp0.."
echo [gritwriter] installing backend
pushd backend
call oc_install.bat %* || ( popd & exit /b 1 )
popd
echo [gritwriter] installing frontend
pushd frontend
call oc_install.bat %* || ( popd & exit /b 1 )
popd
echo [gritwriter] done. Boot with gritwriter.bat
