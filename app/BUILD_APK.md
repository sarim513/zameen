# APK Build Instructions

## Prerequisites
Flutter is not installed on your system. You need to install it first.

## Install Flutter

### Step 1: Download Flutter
1. Go to: https://docs.flutter.dev/get-started/install/windows
2. Download Flutter SDK (latest stable version)
3. Extract to: C:\flutter

### Step 2: Add to PATH
1. Search "Environment Variables" in Windows
2. Edit "Path" variable
3. Add: C:\flutter\bin
4. Click OK

### Step 3: Verify Installation
Open new Command Prompt:
```bash
flutter doctor
```

### Step 4: Accept Android Licenses
```bash
flutter doctor --android-licenses
```
Press 'y' for all prompts

## Build APK

### Debug APK (For Testing)
```bash
cd "c:\Users\sarim\OneDrive\Desktop\property website\property-platform\app"
flutter pub get
flutter build apk --debug
```

Output: `app\build\app\outputs\flutter-apk\app-debug.apk`

### Release APK (For Distribution)
```bash
cd "c:\Users\sarim\OneDrive\Desktop\property website\property-platform\app"
flutter pub get
flutter build apk --release
```

Output: `app\build\app\outputs\flutter-apk\app-release.apk`

## Alternative: Use Online Flutter Builder

If you don't want to install Flutter locally:

1. **Codemagic** (Free): https://codemagic.io
   - Sign up with GitHub
   - Connect your repository
   - Build APK online

2. **AppCircle** (Free): https://appcircle.io
   - Upload your Flutter project
   - Build APK in cloud

## Quick Test Without Building

Use **DartPad** for quick Flutter testing:
https://dartpad.dev

But for full APK, Flutter installation is required.

## Installation Time
- Flutter Download: ~5 minutes
- Installation: ~2 minutes
- First Build: ~10 minutes
- Subsequent Builds: ~2 minutes

Total: ~20 minutes for first time setup
