## 2024-05-15 - Prevent Hardcoded API Keys in Source Code
**Vulnerability:** Hardcoded API keys (GEMINI_API_KEY and MUSIC_API_KEY) found in source code placeholder (`main.dart`), posing a risk of accidental exposure in source control.
**Learning:** Developers often leave placeholders in the code, which could easily be replaced with real keys during development and accidentally committed, leading to severe credential leaks and potential API abuse.
**Prevention:** Always use `const String.fromEnvironment('KEY_NAME')` to load API keys securely at compile time. This ensures secrets are passed via build flags (`--dart-define`) and never stored in the source code repository.
