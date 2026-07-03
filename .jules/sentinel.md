## 2024-05-15 - Hardcoded API Keys in Flutter App
**Vulnerability:** Hardcoded API keys (Gemini and Music API keys) were present in `lib/main.dart` source code.
**Learning:** Committing API keys in plaintext exposes them to anyone with repository access and makes it impossible to change keys without a code redeployment.
**Prevention:** Use `String.fromEnvironment` to load API keys securely at compile time, passing them via the `--dart-define` flag during build/run.
