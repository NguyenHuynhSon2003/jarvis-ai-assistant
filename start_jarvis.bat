@echo off
title J.A.R.V.I.S Server
cd /d "%~dp0"

echo Dang khoi dong J.A.R.V.I.S tai http://127.0.0.1:8000 ...
echo Dong cua so nay hoac nhan Ctrl+C de tat server.
echo.

start "" "http://127.0.0.1:8000"
".venv\Scripts\uvicorn.exe" app:app --host 127.0.0.1 --port 8000
pause
