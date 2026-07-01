## 2026-07-01 - Secure API Key Loading in Flutter
**Vulnerability:** Hardcoded API key placeholders (`'YOUR_GEMINI_API_KEY_HERE'`, `'YOUR_MUSIC_API_KEY_HERE'`) present in source code which could lead to real keys being checked in.
**Learning:** In Flutter web/mobile apps, secrets should not be stored as plaintext strings in the source because they can be easily extracted from compiled binaries or committed to version control.
**Prevention:** Use `const String.fromEnvironment('KEY_NAME')` to load secrets securely at compile time. This ensures keys are passed via the `--dart-define` flag during CI/CD build processes rather than living in the codebase.
