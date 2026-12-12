@echo off
setlocal
cd /d "%~dp0.."
echo [gritlayout] installing the engine
pushd backend
call oc_install.bat || ( popd & exit /b 1 )
popd
echo [gritlayout] installing the font library
call setup\install_fonts.bat || echo [gritlayout] the font library did not install, retry with gritlayout.bat install-fonts
if /i not "%~1"=="--lite" goto :core
if exist native\target\release\gritlayout-core.exe goto :kept
if exist native\bin\gritlayout-core.exe goto :kept
:core
echo [gritlayout] building the layout core
call setup\install_core.bat || exit /b 1
goto :frontend
:kept
echo [gritlayout] keeping the layout core already built (--lite)
:frontend
echo [gritlayout] installing the frontend
pushd frontend
call oc_install.bat || ( popd & exit /b 1 )
popd
echo [gritlayout] done. Boot with gritlayout.bat
