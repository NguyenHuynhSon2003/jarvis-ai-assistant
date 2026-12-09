@echo off
title Cai dat J.A.R.V.I.S — 1-Click Setup
cd /d "%~dp0"

echo ==================================================
echo      CAI DAT TU DONG J.A.R.V.I.S AI ASSISTANT
echo ==================================================
echo.

REM 1. Kiem tra Python
set "PY_CMD="
where python >nul 2>nul && set "PY_CMD=python"
if not defined PY_CMD (
    where py >nul 2>nul && set "PY_CMD=py -3"
)
if not defined PY_CMD (
    echo [LOI] May ban chua cai Python 3.10+ hoac chua tick "Add Python to PATH".
    echo Tai Python tai: https://www.python.org/downloads/
    echo.
    pause
    exit /b 1
)

echo [1/4] Da tim thay Python:
%PY_CMD% --version
echo.

REM 2. Tao moi truong ao .venv
if not exist ".venv\Scripts\python.exe" (
    echo [2/4] Dang tao moi truong ao .venv...
    %PY_CMD% -m venv .venv
    if errorlevel 1 (
        echo [LOI] Khong the tao moi truong ao .venv.
        pause
        exit /b 1
    )
) else (
    echo [2/4] Moi truong ao .venv da ton tai, bo qua.
)
echo.

REM 3. Cai dat thu vien
echo [3/4] Dang cai dat cac thu vien trong requirements.txt...
".venv\Scripts\python.exe" -m pip install --upgrade pip >nul 2>nul
".venv\Scripts\pip.exe" install -r requirements.txt
if errorlevel 1 (
    echo [LOI] Cai dat thu vien that bai. Kiem tra ket noi mang roi thu lai.
    pause
    exit /b 1
)
echo.

REM 4. Tao file .env neu chua co
if not exist ".env" (
    echo [4/4] Dang tao file .env tu .env.example...
    copy /Y ".env.example" ".env" >nul
    echo.
    echo ==================================================
    echo   CAI DAT HOAN TAT!
    echo ==================================================
    echo Notepad se mo file .env ngay bay gio.
    echo Hay dien 2 API key mien phi vao .env roi luu lai (Ctrl+S):
    echo   - GEMINI_API_KEY : https://aistudio.google.com
    echo   - TAVILY_API_KEY : https://tavily.com
    echo.
    echo Sau khi luu .env, hay click dup "start_jarvis.bat" de chay J.A.R.V.I.S!
    echo.
    start notepad ".env"
) else (
    echo [4/4] File .env da ton tai.
    echo.
    echo ==================================================
    echo   CAI DAT HOAN TAT!
    echo   Click dup "start_jarvis.bat" de chay J.A.R.V.I.S!
    echo ==================================================
)
echo.
pause
