@echo off
cd /d "%~dp0"
start "gritaudio engine" cmd /k backend\boot_backend.bat
start "gritaudio interface" cmd /k frontend\boot_frontend.bat
echo gritaudio interface http://localhost:3060 and engine http://127.0.0.1:8060
