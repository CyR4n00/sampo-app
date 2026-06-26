## 2024-06-26 - Prevent Hardcoded API Keys in Flutter Apps
**Vulnerability:** Found placeholder API keys (`YOUR_GEMINI_API_KEY_HERE`, `YOUR_MUSIC_API_KEY_HERE`) hardcoded in `lib/main.dart` which could lead to accidental secret leaks if replaced with real keys and committed.
**Learning:** Hardcoding secrets directly in Flutter source code, even as placeholders, establishes a risky pattern for developers modifying the code.
**Prevention:** Always use `String.fromEnvironment('KEY_NAME')` in Flutter to load sensitive keys securely at compile time. Keys should be provided via `--dart-define=KEY_NAME=value` during build/run commands instead of being stored in the codebase.
