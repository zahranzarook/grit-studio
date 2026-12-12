@echo off
setlocal
cd /d "%~dp0.."
set "OPT=%~1"
if defined OPT if /i not "%OPT%"=="--lite" ( echo [gritavatar] error: the only option of install is --lite, not %OPT% 1>&2 & exit /b 1 )
echo [gritavatar] installing engine
call setup\install_backend.bat || exit /b 1
echo [gritavatar] building the character module
call setup\build_native.bat || ( echo [gritavatar] error: the character module did not build; run gritavatar.bat doctor 1>&2 & exit /b 1 )
echo [gritavatar] installing frontend
call setup\install_frontend.bat || exit /b 1
if /i not "%OPT%"=="--lite" (
  echo [gritavatar] installing the local voice ^(Kokoro, about 350 MB, once^)
  call setup\setup_local_voice.bat || echo [gritavatar] the local voice was not installed; everything else works. Install it later in Preferences, Voice, or with setup\setup_local_voice.bat
)
echo [gritavatar] done. Boot with gritavatar.bat
exit /b 0
