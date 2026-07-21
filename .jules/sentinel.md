## 2024-07-21 - Hardcoded API Keys in main.dart
**Vulnerability:** API keys (GEMINI_API_KEY and MUSIC_API_KEY) were hardcoded as placeholder strings in `main.dart`.
**Learning:** Hardcoding API keys directly in Dart source code, even if they are placeholders, presents a severe risk of developers committing their actual keys during development or testing, exposing them in the repository.
**Prevention:** Use `String.fromEnvironment()` to securely load API keys passed as compile-time arguments via `--dart-define`, rather than directly initializing them as strings in the code.
