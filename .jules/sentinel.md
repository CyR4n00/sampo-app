## 2024-08-01 - Remove Hardcoded API Keys
**Vulnerability:** Hardcoded API keys (GEMINI_API_KEY, MUSIC_API_KEY) found in the codebase.
**Learning:** Hardcoding API keys directly into source code, even as placeholders, risks accidental committal of live secrets, exposing sensitive accounts to unauthorized access and potential financial loss.
**Prevention:** Always load sensitive credentials securely at runtime or compile-time using environment variables (e.g., `String.fromEnvironment()` in Dart/Flutter) and ensure local configuration scripts defining these variables are excluded from version control (e.g., via `.gitignore`).
