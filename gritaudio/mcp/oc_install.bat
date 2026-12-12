@echo off
cd /d "%~dp0"
python -m venv .venv
.venv\Scripts\python -m pip install -q --upgrade pip
.venv\Scripts\python -m pip install -q -r requirements.txt
echo gritaudio MCP server ready. Start gritaudio, then register the server with your agent:
echo   command: %CD%\.venv\Scripts\python.exe
echo   args:    ["%CD%\gritaudio_mcp.py"]
