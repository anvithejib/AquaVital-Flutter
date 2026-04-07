@echo off
:: ============================================================
:: AquaVital - Quick Start Script
:: Simple script to run the project quickly
:: ============================================================

echo.
echo ========================================
echo   AquaVital - Quick Start
echo ========================================
echo.

cd /d "%~dp0aquavital"

echo [1/3] Installing dependencies...
call flutter pub get
if %errorlevel% neq 0 (
    echo [ERROR] Failed to install dependencies.
    pause
    exit /b 1
)

echo.
echo [2/3] Checking for connected devices...
call flutter devices

echo.
echo [3/3] Launching AquaVital...
echo.
echo The app will start momentarily.
echo Press Ctrl+C to stop the app.
echo.

call flutter run

pause
