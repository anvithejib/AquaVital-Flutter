@echo off
:: ============================================================
:: AquaVital - Build Release APK Script
:: This script builds a production-ready APK for submission
:: ============================================================

echo.
echo ========================================
echo   AquaVital - Build Release APK
echo ========================================
echo.

cd /d "%~dp0aquavital"

echo [INFO] Building release APK...
echo This may take a few minutes.
echo.

call flutter build apk --release

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo [SUCCESS] APK built successfully!
    echo ========================================
    echo.
    echo APK location:
    echo   aquavital\build\app\outputs\flutter-apk\app-release.apk
    echo.
    echo You can now:
    echo   1. Install on Android device: adb install build\app\outputs\flutter-apk\app-release.apk
    echo   2. Share the APK for submission
    echo   3. Upload to Google Play Console
    echo.
    
    dir "build\app\outputs\flutter-apk\app-release.apk" 2>nul
) else (
    echo.
    echo ========================================
    echo [ERROR] Build failed.
    echo ========================================
    echo.
    echo Common issues:
    echo   - Android SDK not configured
    echo   - Java JDK not installed or not in PATH
    echo   - Missing Android licenses
    echo.
    echo Run 'flutter doctor' to diagnose issues.
    echo.
)

pause
