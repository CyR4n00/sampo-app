## 2024-05-24 - API Keys Hardcoded in Source Code
**Vulnerability:** API keys (Gemini and Music API) were hardcoded in the frontend source code (`lib/main.dart`).
**Learning:** Hardcoding sensitive keys directly into version-controlled source code exposes them to anyone with access to the repository, leading to potential unauthorized access or API abuse.
**Prevention:** Use build-time configuration variables (like `String.fromEnvironment()` in Dart/Flutter) and pass them during build commands (e.g., `--dart-define=GEMINI_API_KEY=...`) to securely inject secrets without exposing them in the source.
