## 2024-05-18 - Hardcoded API Keys in Source Code
**Vulnerability:** The README instructed users to hardcode their Gemini and Music API keys directly into `lib/main.dart`.
**Learning:** Hardcoding API keys in source files is a critical vulnerability as it leads to accidental commits of secrets to version control.
**Prevention:** Use compile-time environment variables (e.g., `String.fromEnvironment`) and pass secrets during build/run via the `--dart-define` flag.
