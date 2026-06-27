## 2024-05-24 - Prevent Hardcoded Secrets in Flutter

**Vulnerability:** Found hardcoded placeholder strings for sensitive API keys (`GEMINI_API_KEY`, `MUSIC_API_KEY`) in `lib/main.dart`, which encourages users to commit secrets directly into the repository.
**Learning:** Hardcoding secrets in the codebase, even as placeholders for developers to fill in, is a critical security risk. It makes it easy for developers to accidentally commit their real API keys to version control.
**Prevention:** In Flutter, use `const String.fromEnvironment('API_KEY_NAME')` to load API keys securely at compile time. Pass the actual keys during the build or run process using the `--dart-define` flag (e.g., `flutter run --dart-define=API_KEY_NAME="YOUR_KEY"`). This pattern keeps secrets out of the source code.
