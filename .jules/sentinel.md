## 2024-05-20 - Hardcoded API Keys
**Vulnerability:** API keys (GEMINI_API_KEY, MUSIC_API_KEY) were hardcoded directly in `lib/main.dart` and README instructions.
**Learning:** Hardcoding secrets in source code risks exposing them to version control and public repositories.
**Prevention:** Use `String.fromEnvironment()` in Dart to load secrets at compile time and pass them via `--dart-define` during build/run commands.
