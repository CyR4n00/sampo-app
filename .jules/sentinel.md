## 2026-06-19 - [Fix Hardcoded Secrets]
**Vulnerability:** The `lib/main.dart` file previously included hardcoded placeholder strings for `GEMINI_API_KEY` and `MUSIC_API_KEY` which is a critical security vulnerability and against the project's memory.
**Learning:** Hardcoded secrets present a risk of being committed to version control and exposed. Dart allows reading values at compile-time to prevent this.
**Prevention:** Use `const String.fromEnvironment('KEY_NAME')` to load API keys securely at compile time. Keys can then be passed securely via the `--dart-define` flag during `flutter run` or `flutter build`.
