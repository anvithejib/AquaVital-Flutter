# 🚀 AquaVital - Complete Setup & Usage Guide

## 📋 Quick Start Guide

### Prerequisites

Before running the project, ensure you have:

| Software | Version | Download Link |
|----------|---------|---------------|
| **Flutter SDK** | 3.0+ | https://flutter.dev/docs/get-started/install |
| **Dart SDK** | 3.0+ | Included with Flutter |
| **Android Studio** | Latest | https://developer.android.com/studio (for Android) |
| **VS Code** (Optional) | Latest | https://code.visualstudio.com/ (for development) |
| **Git** (Optional) | Latest | https://git-scm.com/ (for version control) |

---

## 🎯 Option 1: Automated Setup (Recommended)

### For Windows Users

Three batch scripts are provided in the project root:

#### 🟢 **QUICK_START.bat** - Fastest Way to Run
```
Double-click: QUICK_START.bat
```
**What it does:**
1. Installs dependencies (`flutter pub get`)
2. Checks connected devices
3. Launches the app on default device

**Best for:** Quick testing, already have Flutter set up

---

#### 🟡 **RUN_PROJECT.bat** - Full Setup with Options
```
Double-click: RUN_PROJECT.bat
```
**What it does:**
1. ✅ Checks Flutter installation
2. ✅ Runs Flutter Doctor
3. ✅ Verifies project structure
4. ✅ Installs dependencies
5. ✅ (Optional) Runs code analysis
6. ✅ (Optional) Runs unit tests
7. ✅ Checks available devices
8. ✅ Lets you choose run target (Chrome, Windows, Android, Emulator)
9. ✅ Launches the app

**Best for:** First-time setup, comprehensive testing, lab demonstration

---

#### 🔵 **BUILD_APK.bat** - Create Release APK
```
Double-click: BUILD_APK.bat
```
**What it does:**
1. Builds production-ready APK
2. Shows APK location
3. Provides install instructions

**Best for:** Final submission, sharing with examiner

---

## 🎯 Option 2: Manual Setup (For Learning)

### Step 1: Install Flutter

#### Windows:
```powershell
# Download Flutter SDK
# Extract to C:\src\flutter

# Add to PATH (PowerShell as Administrator):
[Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\src\flutter\bin", [EnvironmentVariableTarget]::Machine)

# Restart terminal and verify:
flutter --version
```

#### macOS/Linux:
```bash
# Clone Flutter SDK
git clone https://github.com/flutter/flutter.git -b stable $HOME/flutter

# Add to PATH
echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.bashrc
source ~/.bashrc

# Verify
flutter --version
```

---

### Step 2: Run Flutter Doctor

```bash
flutter doctor -v
```

**Expected Output:**
```
[✓] Flutter (Channel stable, 3.x.x, on ...)
[✓] Android toolchain - develop for Android devices
[✓] Chrome - develop for the web
[✓] Android Studio
[✓] Connected device
```

**Fix any [✗] issues before continuing.**

---

### Step 3: Enable Platforms (if needed)

```bash
# Enable Windows desktop (optional)
flutter config --enable-windows-desktop

# Enable Web (optional)
flutter config --enable-web

# Enable Android
flutter config --enable-android
```

---

### Step 4: Navigate to Project

```bash
cd "C:\Users\Anvit\OneDrive\Desktop\LAB PROJECT\aquavital"
```

---

### Step 5: Install Dependencies

```bash
flutter pub get
```

**Expected Output:**
```
Running "flutter pub get" in aquavital...
Resolving dependencies...
Got dependencies!
```

---

### Step 6: Verify Setup

```bash
# Analyze code (optional)
flutter analyze

# Run tests (optional)
flutter test
```

---

### Step 7: Run the App

#### Option A: Chrome (Fastest, No Emulator Needed)
```bash
flutter run -d chrome
```

#### Option B: Windows Desktop (If Enabled)
```bash
flutter run -d windows
```

#### Option C: Connected Android Device
```bash
# Enable USB debugging on device
# Connect via USB
flutter run
```

#### Option D: Android Emulator
```bash
# List available emulators
flutter emulators

# Launch emulator
flutter emulators --launch <emulator_id>

# Wait for emulator to boot, then:
flutter run
```

#### Option E: iOS Simulator (macOS only)
```bash
flutter run -d ios
```

---

## 🎯 Option 3: IDE Setup

### VS Code Setup

1. **Install Extensions:**
   - Flutter (by Dart Code)
   - Dart (by Dart Code)

2. **Open Project:**
   ```
   File → Open Folder → Select aquavital folder
   ```

3. **Run:**
   - Press `F5` or
   - Click "Run" → "Start Debugging" or
   - Click "Run" in top bar (appears in main.dart)

---

### Android Studio Setup

1. **Install Plugins:**
   - Settings → Plugins → Search "Flutter" → Install
   - Restart Android Studio

2. **Open Project:**
   ```
   File → Open → Select aquavital folder
   ```

3. **Configure:**
   - Wait for Gradle sync
   - Select device from dropdown
   - Click Run (green play button)

---

## 📱 Running on Physical Android Device

### Setup Steps:

1. **Enable Developer Options:**
   - Settings → About Phone → Tap "Build Number" 7 times

2. **Enable USB Debugging:**
   - Settings → Developer Options → USB Debugging → ON

3. **Connect via USB:**
   - Connect phone to computer
   - Accept USB debugging prompt on phone

4. **Verify Connection:**
   ```bash
   flutter devices
   ```
   Should show your device.

5. **Run:**
   ```bash
   flutter run
   ```

---

## 🏗️ Building for Production

### Build APK (Android)
```bash
flutter build apk --release
```
**Output:** `build/app/outputs/flutter-apk/app-release.apk`

### Build App Bundle (for Play Store)
```bash
flutter build appbundle --release
```
**Output:** `build/app/outputs/bundle/release/app-release.aab`

### Build for Web
```bash
flutter build web --release
```
**Output:** `build/web/` (upload to any web server)

### Build for Windows
```bash
flutter build windows --release
```
**Output:** `build/windows/runner/Release/`

---

## 🧪 Testing

### Run All Tests
```bash
flutter test
```

### Run Specific Test
```bash
flutter test test/model_test.dart
```

### Run with Coverage
```bash
flutter test --coverage
```

### Run Widget Tests
```bash
flutter test test/widget_test.dart
```

---

## 📦 Project Structure Overview

```
aquavital/
│
├── lib/                          # Source code
│   ├── main.dart                 # App entry point
│   ├── core/                     # Theme, colors, utilities
│   ├── models/                   # Data models (8 files)
│   ├── services/                 # Database, notifications
│   ├── providers/                # State management
│   ├── agents/                   # AI agents (6 files)
│   ├── screens/                  # UI screens (8 files)
│   ├── widgets/                  # Reusable components (3 files)
│   ├── data/                     # Reserved for future
│   └── utils/                    # Reserved for future
│
├── test/                         # Unit tests
│   └── model_test.dart
│
├── assets/                       # Fonts, images
│   └── fonts/                    # Add Poppins fonts here
│
├── android/                      # Android configuration
│   └── app/src/main/
│       └── AndroidManifest.xml
│
├── pubspec.yaml                  # Dependencies
│
└── Documentation/
    ├── README.md                 # Project overview
    ├── SYNOPSIS.md               # Lab report
    ├── VIVA_PREP.md              # 50+ Q&A
    ├── ROADMAP.md                # 8-week plan
    ├── DELIVERABLES.md           # Extra deliverables
    └── PROJECT_COMPLETE.md       # Completion summary
```

---

## 🔧 Common Issues & Solutions

### Issue 1: "flutter: command not found"
**Solution:** Add Flutter to PATH environment variable
```powershell
# Windows (PowerShell as Admin):
[Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\src\flutter\bin", [EnvironmentVariableTarget]::Machine)
```

---

### Issue 2: "No devices found"
**Solution:** 
- For Web: `flutter config --enable-web` then `flutter run -d chrome`
- For Android: Connect device or start emulator
- Check: `flutter devices`

---

### Issue 3: "Gradle build failed"
**Solution:**
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

---

### Issue 4: "Package not found" errors
**Solution:**
```bash
# Clear pub cache
flutter pub cache repair
flutter pub get
```

---

### Issue 5: "Android license status unknown"
**Solution:**
```bash
flutter doctor --android-licenses
# Accept all licenses
```

---

### Issue 6: App crashes on startup
**Solution:**
1. Check console for error messages
2. Ensure all dependencies installed: `flutter pub get`
3. Clean build: `flutter clean && flutter pub get`
4. Run in debug mode to see detailed errors

---

### Issue 7: Hot reload not working
**Solution:**
- Save the file (Ctrl+S)
- Press `r` in terminal for hot reload
- Press `R` for hot restart (full restart)
- Some changes require full restart

---

## 🎓 For Lab Submission

### Checklist Before Submission:

- [ ] Flutter installed and working
- [ ] `flutter doctor` shows no critical errors
- [ ] Dependencies installed (`flutter pub get`)
- [ ] App runs successfully on at least one device
- [ ] All tests pass (`flutter test`)
- [ ] APK built successfully (`flutter build apk --release`)
- [ ] Documentation complete (all .md files present)
- [ ] Can demonstrate all features working
- [ ] Viva answers practiced

### Submission Package:

1. **Source Code:** Entire `aquavital` folder
2. **APK File:** `aquavital/build/app/outputs/flutter-apk/app-release.apk`
3. **Documentation:**
   - SYNOPSIS.md (main report)
   - README.md (project overview)
   - VIVA_PREP.md (for your preparation)
4. **Demo:** Live demonstration or video recording

---

## 📞 Quick Command Reference

| Task | Command |
|------|---------|
| Check Flutter | `flutter --version` |
| Check Setup | `flutter doctor -v` |
| Install Deps | `flutter pub get` |
| Run App | `flutter run` |
| Run on Chrome | `flutter run -d chrome` |
| Run on Windows | `flutter run -d windows` |
| Run Tests | `flutter test` |
| Analyze Code | `flutter analyze` |
| Clean Build | `flutter clean` |
| Build APK | `flutter build apk --release` |
| List Devices | `flutter devices` |
| List Emulators | `flutter emulators` |
| Format Code | `flutter format .` |

---

## 🎉 You're All Set!

The AquaVital project is complete and ready to run. Follow the steps above based on your setup:

- **Fastest:** Run `QUICK_START.bat`
- **Complete Setup:** Run `RUN_PROJECT.bat`
- **Build APK:** Run `BUILD_APK.bat`
- **Manual Control:** Follow manual steps above

**Good luck with your lab evaluation! 🎓**

---

*Last Updated: April 2026 | AquaVital v1.0.0*
