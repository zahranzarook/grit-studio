@echo off
setlocal
cd /d "%~dp0.."
echo [gritpdf] installing backend
pushd backend
call oc_install.bat %* || ( popd & exit /b 1 )
popd
echo [gritpdf] installing frontend
pushd frontend
call oc_install.bat %* || ( popd & exit /b 1 )
popd
echo [gritpdf] done. Boot with gritpdf.bat
