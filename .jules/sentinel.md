## 2024-06-30 - Prevent Hardcoded API Keys
**Vulnerability:** API keys for Gemini and MusicGen were hardcoded directly in `my_life_ost_app/lib/main.dart` as string placeholders.
**Learning:** Hardcoding sensitive information like API keys in source code is a critical vulnerability as it exposes secrets to anyone who has access to the codebase or who decompiles the application.
**Prevention:** Always load API keys securely at compile time using `String.fromEnvironment()` instead of hardcoding them, and pass them during build/run commands via the `--dart-define` flag.
