# 🚀 How to Run VehiclePro

Follow these steps to launch the Smart Vehicle Service application on your device or emulator.

## Prerequisites
1.  **Flutter SDK**: Ensure you have Flutter installed (`flutter --version`).
2.  **Android Studio / VS Code**: Recommended IDEs.
3.  **Emulator/Device**: Have an Android Emulator or physical device connected and recognized via `flutter devices`.

## Quick Start Commands

### 1. Install Dependencies
Fetch all required packages from `pubspec.yaml`:
```bash
flutter pub get
```

### 2. Run Code Generation
The app uses `freezed` and `riverpod_generator`. Ensure all generated files are up to date:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 3. Launch the Application
Run the app in debug mode on your connected device:
```bash
flutter run
```

---

## 🛠️ Build Options

### Release APK (Android)
To generate a production-ready APK for your assignment submission:
```bash
flutter build apk --release
```

### Debugging Features
-   **Shift + R**: Hot Restart (Re-initializes state).
-   **r**: Hot Reload (Injects code changes without losing state).
-   **Connectivity Test**: Toggle Airplane mode to see the **Offline Banner** and cached data fallback (Hive/JSON) in action.

## 🔑 Backend Integration
The app is configured to connect to:
`http://13-60-234-93.nip.io/api`

-   **Cleartext Traffic**: Enabled in `AndroidManifest.xml` to support HTTP testing.
-   **Offline Fallback**: If the backend is unreachable, the app automatically switches to `assets/mock/` JSON data.

## 📍 Required Permissions
The app will request the following on the first launch:
-   **Location**: For "Nearby Service Center" simulation.
-   **Camera**: For uploading vehicle/service photos.
-   **Internet**: For real-time Laravel synchronization.
