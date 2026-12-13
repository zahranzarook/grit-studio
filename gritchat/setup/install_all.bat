@echo off
setlocal
cd /d "%~dp0\.."
echo [gritchat] installing the engine
call backend\oc_install.bat || exit /b 1
echo [gritchat] installing the frontend
call frontend\oc_install.bat || exit /b 1
echo [gritchat] done. Boot with .\gritchat.bat
