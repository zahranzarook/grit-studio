@echo off
setlocal
cd /d "%~dp0.."
echo [grittailor] installing backend
pushd backend
call oc_install.bat || ( popd & exit /b 1 )
popd
where cargo >nul 2>nul && ( call setup\engine_build.bat || exit /b 1 ) && ( call setup\engine_wasm.bat || echo [grittailor] the preview engine was not built, run grittailor engine wasm ) || echo [grittailor] Rust is not installed, the engine needs it: https://rustup.rs
echo [grittailor] installing frontend
pushd frontend
call oc_install.bat || ( popd & exit /b 1 )
popd
echo [grittailor] done. Boot with grittailor.bat
