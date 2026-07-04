## 2024-05-18 - Hardcoded API Keys in Source Code
**Vulnerability:** Gemini and Music API keys were instructed to be hardcoded in `lib/main.dart` in the `README.md`.
**Learning:** Hardcoding secrets in application source code, especially client-side applications like Flutter, exposes them to anyone with access to the source code or who decompiles the application.
**Prevention:** Use environment variables and pass them at compile/build time using `--dart-define` and retrieve them in code using `const String.fromEnvironment()`. Never commit secrets.
