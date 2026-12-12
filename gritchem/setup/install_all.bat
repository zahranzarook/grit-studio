@echo off
setlocal
cd /d "%~dp0.."
echo [gritchem] installing backend
pushd backend
call oc_install.bat %* || ( popd & exit /b 1 )
popd
echo [gritchem] installing frontend
pushd frontend
call oc_install.bat %* || ( popd & exit /b 1 )
popd
echo [gritchem] done. Boot with gritchem.bat
