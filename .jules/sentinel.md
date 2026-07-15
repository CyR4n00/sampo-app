## 2024-07-15 - Hardcoded API Keys in `main.dart`
**Vulnerability:** Hardcoded `GEMINI_API_KEY` and `MUSIC_API_KEY` strings found directly in `main.dart` source code, exposing sensitive credentials to anyone who has access to the codebase or decompiles the application.
**Learning:** Hardcoding credentials in source code is a critical security vulnerability as these strings become part of the version control history and the compiled app binary.
**Prevention:** Use `const String.fromEnvironment('KEY_NAME')` to dynamically load environment variables at compile time. These should be passed to the build process securely via the `--dart-define` flag (e.g., `flutter build --dart-define=GEMINI_API_KEY=YOUR_KEY`).
