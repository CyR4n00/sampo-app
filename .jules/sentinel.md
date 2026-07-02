## 2024-07-02 - Hardcoded API Keys in `lib/main.dart`
**Vulnerability:** Hardcoded API keys (`GEMINI_API_KEY` and `MUSIC_API_KEY`) were present as strings in `lib/main.dart`.
**Learning:** Keys were hardcoded to simplify onboarding for beginners in the README. However, this is a critical security risk if the repository is published publicly or compromised.
**Prevention:** Use `const String.fromEnvironment()` to securely inject API keys at compile time using the `--dart-define` flag. Update onboarding scripts (like `.bat`) to handle these variables instead of asking users to modify source code directly.
