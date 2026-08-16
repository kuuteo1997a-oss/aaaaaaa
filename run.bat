@echo off
chcp 65001 >nul
title BOT v7.5 - DANG CHAY

:: ── Kiểm tra venv ────────────────────────────────────────────────────────
if not exist venv\Scripts\activate.bat (
    echo [LOI] Chua chay setup.bat!
    echo       Chay setup.bat truoc, sau do quay lai chay run.bat.
    pause
    exit /b 1
)

:: ── Kiểm tra .env ────────────────────────────────────────────────────────
if not exist .env (
    echo [LOI] Khong tim thay file .env!
    echo       Copy file .env vao cung thu muc voi run.bat.
    pause
    exit /b 1
)

:: ── Kiểm tra main_script.py ──────────────────────────────────────────────
if not exist main_script.py (
    echo [LOI] Khong tim thay main_script.py!
    pause
    exit /b 1
)

:: ── Kích hoạt venv ───────────────────────────────────────────────────────
call venv\Scripts\activate.bat

:: ── Hiển thị thông tin ───────────────────────────────────────────────────
echo.
echo ========================================
echo   BOT v7.5 - Edge + Playwright
echo   %date% %time%
echo ========================================
echo.

:: ── Tự restart nếu bot crash (tối đa 10 lần) ────────────────────────────
set RESTART_COUNT=0
set MAX_RESTARTS=10

:RUN_BOT
set /a RESTART_COUNT+=1
if %RESTART_COUNT% gtr %MAX_RESTARTS% (
    echo.
    echo [STOP] Da restart %MAX_RESTARTS% lan lien tiep — dung lai de kiem tra loi.
    pause
    exit /b 1
)

if %RESTART_COUNT% gtr 1 (
    echo.
    echo [RESTART #%RESTART_COUNT%/%MAX_RESTARTS%] Khoi dong lai bot sau 5 giay...
    timeout /t 5 /nobreak >nul
)

echo [%time%] Khoi dong bot (lan %RESTART_COUNT%)...
echo.

python main_script.py

set EXIT_CODE=%errorlevel%
echo.
echo [%time%] Bot thoat voi ma: %EXIT_CODE%

:: Nếu thoát bình thường (Ctrl+C hoặc shutdown) → không restart
if %EXIT_CODE% equ 0 (
    echo [STOP] Bot thoat binh thuong.
    goto :END
)

:: Nếu KeyboardInterrupt (exit code 130) → không restart
if %EXIT_CODE% equ 130 (
    echo [STOP] Bot bi dung boi nguoi dung.
    goto :END
)

:: Lỗi khác → restart
echo [CANH BAO] Bot bi crash, tu dong restart...
goto :RUN_BOT

:END
echo.
echo ========================================
echo   BOT DA DUNG
echo   %date% %time%
echo ========================================
pause