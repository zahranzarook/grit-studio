@echo off
setlocal
cd /d "%~dp0.."
echo [gritrig] installing backend
pushd backend
call oc_install.bat || ( popd & exit /b 1 )
popd
where cargo >nul 2>nul || ( echo [gritrig] Rust is not installed, the engine needs it: https://rustup.rs & exit /b 1 )
call setup\engine_build.bat || exit /b 1
echo [gritrig] installing frontend
pushd frontend
call oc_install.bat || ( popd & exit /b 1 )
popd
echo [gritrig] done. Boot with gritrig.bat
