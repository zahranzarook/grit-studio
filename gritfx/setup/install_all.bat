@echo off
setlocal
cd /d "%~dp0.."
echo [gritfx] installing the engine service
pushd backend
call oc_install.bat || ( popd & exit /b 1 )
popd
echo [gritfx] building the compositing engine (the first build takes a few minutes)
call setup\build_native.bat %1 || ( echo [gritfx] the compositing engine did not build, run gritfx.bat doctor & exit /b 1 )
echo [gritfx] installing the interface
pushd frontend
call oc_install.bat || ( popd & exit /b 1 )
popd
if not exist backend\.env copy backend\.env.example backend\.env >nul
echo [gritfx] done. Boot with gritfx.bat
