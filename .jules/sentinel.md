## 2024-05-31 - Fix hardcoded API key pattern
**Vulnerability:** API keys (Gemini and MusicGen) were hardcoded directly in `lib/main.dart` with instructions in the `README.md` encouraging this insecure practice.
**Learning:** Developers often hardcode secrets in client-side applications for ease of local testing, ignoring the risk of accidentally committing these credentials to version control.
**Prevention:** Use `const String.fromEnvironment('KEY_NAME')` to load API keys securely at compile time. Pass these keys using the `--dart-define` flag in build and run commands (e.g., `flutter run --dart-define=KEY_NAME=value`). Update onboarding scripts and documentation to support this secure workflow.
