# WomenScope — Production Build & Delivery Guide

## 1. Prerequisites
Ensure the following tools are installed and on `PATH`:
- Flutter SDK (stable channel)
- Android SDK (`compileSdk 35`, `minSdk 24`, `targetSdk 35`)
- Java 17 (`JAVA_HOME` set)

Verify with:
```bash
flutter doctor -v
```

## 2. Configure Release Signing (Optional for Local Testing, Required for Play Store)
1. Copy `android/key.properties.example` to `android/key.properties`.
2. Fill in your keystore credentials (keep `key.properties` and `*.jks` out of Git).
3. Update `signingConfig` under `buildTypes.release` in `android/app/build.gradle.kts` to use your release signing config.

## 3. Build the Production APK
From the project root (`c:\Users\ELCOT\Desktop\womenscope`):
```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release --dart-define=ENV=prod
```

## 4. APK Output Location
```text
build/app/outputs/flutter-apk/app-release.apk
```

## 5. Install & Verify on Android Device
Via USB debugging (`adb`):
```bash
adb install -r build/app/outputs/flutter-apk/app-release.apk
```
Or copy `app-release.apk` to the Android device, open it, and allow installation from the file manager.

### Post-Install Verification Checklist
- Splash screen displays logo and *"Know Your Rights. Understand Your Power."* and transitions smoothly to Onboarding.
- Language selector switches cleanly between **English** and **தமிழ் (Tamil)**.
- Guest Mode allows browsing all public rights, laws, articles, resources, and helplines without registration.
- Bottom navigation (**Home**, **Explore**, **Learn**, **Saved**, **Profile**) preserves state and back navigation returns to Home.
- Search filters, Learning Centre progress, Quizzes, Bookmarks (offline), Emergency helplines, Privacy Policy, and Data Deletion all work as expected.

> Note: No code or build artifacts were published or pushed to GitHub.
