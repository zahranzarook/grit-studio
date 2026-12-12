@echo off
setlocal
cd /d "%~dp0.."
set "FC_NEXT="
for %%A in (%*) do call :scan "%%~A"
call setup\build_frontend.bat || exit /b 1
call setup\freeze_backend.bat || exit /b 1
if not exist src-tauri\icons\icon.ico call frontend\node_modules\.bin\tauri.cmd icon assets\gritchem_icon.png
call frontend\node_modules\.bin\tauri.cmd build %* || exit /b 1
echo [gritchem] bundles are in src-tauri\target\release\bundle
exit /b 0
:scan
if defined FC_NEXT ( set "GRITCHEM_TARGET=%~1" & set "FC_NEXT=" & exit /b 0 )
if /i "%~1"=="--target" set "FC_NEXT=1"
exit /b 0
