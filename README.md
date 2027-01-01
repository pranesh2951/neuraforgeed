# NeuraForgeEd — Cross-Platform EdTech Application

Flutter + Firebase educational application targeting Android, iOS, Web, Windows, macOS, and Linux, paired with an AI experimentation notebook (`ai/neuraforgeed_AI.ipynb`).

## Architecture

```mermaid
flowchart TD
    Main["lib/main.dart\n(Firebase Init + Auth Gate)"] --> Auth["Firebase Auth\n(authStateChanges Stream)"]
    Auth -->|Unauthenticated| Login["LoginScreen / SignupScreen"]
    Auth -->|Authenticated| Shell["MainScreen"]
    Shell --> Home["HomeScreen"]
    Shell --> Courses["CourseScreen -> CourseDetailScreen"]
    Shell --> Referral["ReferralScreen"]
    NB["ai/neuraforgeed_AI.ipynb\n(Offline AI Experiments)"]
```

## Repository Structure

- `lib/` — Dart/Flutter application source (`main.dart`, `firebase_options.dart`, `screens/`)
- `android/`, `ios/`, `web/`, `windows/`, `macos/`, `linux/` — Platform runner targets
- `test/widget_test.dart` — Widget smoke tests (`CourseScreen`, `ReferralScreen`)
- `firebase.json` — Firebase configuration metadata
- `ai/neuraforgeed_AI.ipynb` — AI experimentation notebook (commit history preserved)

## Technology Stack

Dart `3.14+` · Flutter `3.50+` · Firebase Core/Auth · Google Sign-In · `google_fonts` `^9.0.0` · Jupyter Notebook

## Getting Started

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

## Status & Known Limitations

- **Maturity:** `Blocked` *(Android APK build pending Android SDK/JDK; `flutter pub get`, `flutter analyze` `0 errors / 0 warnings / 61 infos`, and `flutter test` `2/2 PASS` verified locally).*
- **Pending release items:**
  - Android `applicationId` still uses `com.example.neuraforgeed` and release buildType uses debug signing.
  - Firebase client API keys (`AIza...`) should be restricted by package/SHA-1 and origin in Google Cloud Console.
  - `ReferralScreen` share button is currently a placeholder TODO with hardcoded sample progress (`0.4`).

## License

All Rights Reserved. See [LICENSE](./LICENSE).
