## 2024-03-24 - Secure API Key Handling in Flutter
**Vulnerability:** Hardcoded API keys (`GEMINI_API_KEY` and `MUSIC_API_KEY`) found directly in Dart source files (`lib/main.dart`). Hardcoded secrets can be easily decompiled from released application binaries (APK/IPA).
**Learning:** Dart applications compile to a format where strings remain accessible. API keys placed in code represent a severe risk of being extracted. Flutter provides a build-time injection mechanism to address this via `--dart-define`.
**Prevention:** Always use `const String.fromEnvironment('KEY_NAME')` for secrets and pass them to the build or run command via `--dart-define=KEY_NAME=value`. Avoid checking any form of `.env` files into source control that contain actual keys.
