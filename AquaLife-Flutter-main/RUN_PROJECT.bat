@echo off
setlocal enabledelayedexpansion

:: ============================================================
:: AquaVital - Complete Project Setup and Run Script
:: This script will set up and run the entire AquaVital project
:: ============================================================

echo.
echo ============================================================
echo    AquaVital - Water and Health Tracker
echo    Complete Project Setup and Launch Script
echo ============================================================
echo.

:: Set project directory
set "PROJECT_DIR=%~dp0aquavital"

:: Check if project exists
if not exist "%PROJECT_DIR%" (
    echo [ERROR] Project directory not found: %PROJECT_DIR%
    echo Please ensure the aquavital folder exists in the same directory as this script.
    pause
    exit /b 1
)

echo [INFO] Project directory found: %PROJECT_DIR%
echo.

:: ============================================================
:: STEP 1: Check Flutter Installation
:: ============================================================
echo ============================================================
echo STEP 1: Checking Flutter Installation...
echo ============================================================
echo.

where flutter >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARNING] Flutter is not found in PATH.
    echo.
    echo Please install Flutter from: https://flutter.dev/docs/get-started/install
    echo.
    echo Common installation paths:
    echo   - C:\src\flutter\bin
    echo   - C:\Users\%USERNAME%\flutter\bin
    echo   - C:\Development\flutter\bin
    echo.
    echo If Flutter is installed, please add it to your PATH environment variable.
    echo.
    set /p "FLUTTER_PATH=Enter full path to flutter.bat (or press Enter to skip): "
    
    if not "!FLUTTER_PATH!"=="" (
        if exist "!FLUTTER_PATH!" (
            set "FLUTTER_CMD=!FLUTTER_PATH!"
            echo [INFO] Using Flutter: !FLUTTER_CMD!
        ) else (
            echo [ERROR] Flutter executable not found at specified path.
            pause
            exit /b 1
        )
    ) else (
        echo [ERROR] Flutter is required to run this project.
        pause
        exit /b 1
    )
) else (
    set "FLUTTER_CMD=flutter"
    echo [OK] Flutter found in PATH.
)

echo.
echo [INFO] Checking Flutter version...
!FLUTTER_CMD! --version
echo.

:: ============================================================
:: STEP 2: Flutter Doctor Check
:: ============================================================
echo ============================================================
echo STEP 2: Running Flutter Doctor...
echo ============================================================
echo.

!FLUTTER_CMD! doctor --verbose
echo.

set /p "SKIP_DOCTOR=Continue even if there are warnings? (Y/N): "
if /i "!SKIP_DOCTOR!"=="N" (
    echo [INFO] Please fix the issues above and run this script again.
    pause
    exit /b 0
)

:: ============================================================
:: STEP 3: Navigate to Project Directory
:: ============================================================
echo ============================================================
echo STEP 3: Setting Up Project Directory...
echo ============================================================
echo.

cd /d "%PROJECT_DIR%"
echo [INFO] Working directory: %CD%
echo.

:: ============================================================
:: STEP 4: Create Missing Directories (if any)
:: ============================================================
echo ============================================================
echo STEP 4: Ensuring Directory Structure...
echo ============================================================
echo.

if not exist "assets\fonts" (
    echo [INFO] Creating assets/fonts directory...
    mkdir "assets\fonts"
)

if not exist "android\app\src\main" (
    echo [INFO] Creating Android directory structure...
    mkdir "android\app\src\main" 2>nul
)

echo [OK] Directory structure verified.
echo.

:: ============================================================
:: STEP 5: Install Dependencies
:: ============================================================
echo ============================================================
echo STEP 5: Installing Dependencies...
echo ============================================================
echo.

echo [INFO] Running flutter pub get...
!FLUTTER_CMD! pub get

if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Failed to install dependencies.
    echo Please check the errors above and fix them before continuing.
    echo.
    echo Common issues:
    echo   - Network connectivity problems
    echo   - Outdated Flutter SDK
    echo   - Invalid pubspec.yaml syntax
    echo.
    pause
    exit /b 1
)

echo.
echo [OK] Dependencies installed successfully.
echo.

:: ============================================================
:: STEP 6: Analyze Code (Optional but Recommended)
:: ============================================================
echo ============================================================
echo STEP 6: Analyzing Code...
echo ============================================================
echo.

set /p "RUN_ANALYZE=Run code analysis? (Y/N): "
if /i "!RUN_ANALYZE!"=="Y" (
    echo [INFO] Running flutter analyze...
    !FLUTTER_CMD! analyze
    
    if %errorlevel% neq 0 (
        echo.
        echo [WARNING] Code analysis found issues. These are non-critical for lab projects.
        echo You can fix them later or continue to run the app.
        echo.
    ) else (
        echo [OK] Code analysis passed with no issues.
        echo.
    )
) else (
    echo [INFO] Skipping code analysis.
    echo.
)

:: ============================================================
:: STEP 7: Run Tests (Optional)
:: ============================================================
echo ============================================================
echo STEP 7: Running Tests...
echo ============================================================
echo.

set /p "RUN_TESTS=Run unit tests? (Y/N): "
if /i "!RUN_TESTS!"=="Y" (
    echo [INFO] Running flutter test...
    !FLUTTER_CMD! test
    
    if %errorlevel% neq 0 (
        echo.
        echo [WARNING] Some tests failed. You can fix them later or continue.
        echo.
    ) else (
        echo [OK] All tests passed.
        echo.
    )
) else (
    echo [INFO] Skipping tests.
    echo.
)

:: ============================================================
:: STEP 8: Check Available Devices
:: ============================================================
echo ============================================================
echo STEP 8: Checking Available Devices...
echo ============================================================
echo.

!FLUTTER_CMD! devices
echo.

:: ============================================================
:: STEP 9: Choose Run Target
:: ============================================================
echo ============================================================
echo STEP 9: Select Run Target
echo ============================================================
echo.
echo Available options:
echo   1. Chrome (Web) - Fastest, no emulator needed
echo   2. Windows (Desktop) - If enabled
echo   3. Connected Android Device
echo   4. Android Emulator
echo   5. iOS Simulator (macOS only)
echo   6. Custom device/argument
echo.

set /p "CHOICE=Enter your choice (1-6): "

set "RUN_ARGS="

if "!CHOICE!"=="1" (
    set "RUN_ARGS=-d chrome"
    echo [INFO] Will run on Chrome (Web).
) else if "!CHOICE!"=="2" (
    set "RUN_ARGS=-d windows"
    echo [INFO] Will run on Windows Desktop.
) else if "!CHOICE!"=="3" (
    echo [INFO] Will run on connected Android device.
    echo Make sure your device is connected via USB with USB debugging enabled.
) else if "!CHOICE!"=="4" (
    echo [INFO] Starting Android Emulator...
    echo.
    echo Available emulators:
    !FLUTTER_CMD! emulators
    echo.
    set /p "EMULATOR_ID=Enter emulator ID (or press Enter for default): "
    if not "!EMULATOR_ID!"=="" (
        echo [INFO] Launching emulator: !EMULATOR_ID!
        !FLUTTER_CMD! emulators --launch !EMULATOR_ID!
        echo [INFO] Waiting for emulator to boot...
        timeout /t 15 /nobreak >nul
    ) else (
        echo [INFO] Using default emulator.
    )
) else if "!CHOICE!"=="5" (
    set "RUN_ARGS=-d ios"
    echo [INFO] Will run on iOS Simulator.
) else if "!CHOICE!"=="6" (
    set /p "CUSTOM_ARGS=Enter custom device argument (e.g., -d pixel_5): "
    set "RUN_ARGS=!CUSTOM_ARGS!"
) else (
    echo [WARNING] Invalid choice. Will attempt to run on default device.
)

echo.

:: ============================================================
:: STEP 10: Run the Application
:: ============================================================
echo ============================================================
echo STEP 10: Launching AquaVital...
echo ============================================================
echo.

echo [INFO] Command: !FLUTTER_CMD! run !RUN_ARGS!
echo.
echo ============================================================
echo The app will now launch. Watch for output below.
Press Ctrl+C to stop the app.
echo ============================================================
echo.

!FLUTTER_CMD! run !RUN_ARGS!

if %errorlevel% neq 0 (
    echo.
    echo ============================================================
    echo [ERROR] Application exited with errors.
    echo Please check the output above for details.
    echo.
    echo Common issues:
    echo   - No device connected
    echo   - Missing platform support (enable with flutter config)
    echo   - Compilation errors in code
    echo ============================================================
) else (
    echo.
    echo ============================================================
    echo [SUCCESS] Application completed successfully.
    echo ============================================================
)

echo.
pause
