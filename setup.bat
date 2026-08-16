@echo off
chcp 65001 >nul
title BOT SETUP

echo.
echo ========================================
echo   BOT v7.5 - SETUP (chạy 1 lần duy nhất)
echo ========================================
echo.

:: ── Kiểm tra Python ──────────────────────────────────────────────────────
python --version >nul 2>&1
if errorlevel 1 (
    echo [LOI] Chua cai Python! Tai tai: https://python.org/downloads
    echo       Nho tick "Add Python to PATH" khi cai.
    pause
    exit /b 1
)
for /f "tokens=*" %%v in ('python --version') do echo [OK] %%v

:: ── Tạo venv ─────────────────────────────────────────────────────────────
echo.
echo [1/5] Tao virtual environment...
if exist venv (
    echo      venv da ton tai, bo qua.
) else (
    python -m venv venv
    if errorlevel 1 (
        echo [LOI] Khong tao duoc venv!
        pause
        exit /b 1
    )
    echo      [OK] venv tao thanh cong.
)

:: ── Kích hoạt venv ───────────────────────────────────────────────────────
call venv\Scripts\activate.bat

:: ── Nâng pip ─────────────────────────────────────────────────────────────
echo.
echo [2/5] Nang cap pip...
python -m pip install --upgrade pip --quiet
echo      [OK] pip da cap nhat.

:: ── Cài thư viện ─────────────────────────────────────────────────────────
echo.
echo [3/5] Cai thu vien tu requirements.txt...
pip install -r requirements.txt
if errorlevel 1 (
    echo [LOI] Cai thu vien that bai!
    pause
    exit /b 1
)
echo      [OK] Thu vien da cai xong.

:: ── Cài Playwright browser ───────────────────────────────────────────────
echo.
echo [4/5] Cai Playwright browser (Chromium)...
python -m playwright install chromium
if errorlevel 1 (
    echo [CANH BAO] Playwright install that bai — thu patchright...
    python -m patchright install chromium
)
echo      [OK] Browser san sang.

:: ── Tạo thư mục cần thiết ────────────────────────────────────────────────
echo.
echo [5/5] Tao thu muc log va data...
if not exist logs         mkdir logs
if not exist logs\code_history  mkdir logs\code_history
if not exist browser_profiles   mkdir browser_profiles
echo      [OK] Thu muc san sang.

:: ── Xong ─────────────────────────────────────────────────────────────────
echo.
echo ========================================
echo   SETUP HOAN TAT!
echo   Kiem tra file .env truoc khi chay bot.
echo   Sau do chay: run.bat
echo ========================================
echo.
pause