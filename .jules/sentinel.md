## 2026-06-22 - [CRITICAL] Prevent Hardcoded Secrets in Flutter

**Vulnerability:** API keys (GEMINI_API_KEY, MUSIC_API_KEY) were hardcoded in lib/main.dart or provided as explicit placeholders. Developers were instructed to write their raw secrets directly in the source code.
**Learning:** This is a common but dangerous pattern that often leads to secrets being committed to version control. In a mobile/frontend codebase, secrets need to be passed at build time.
**Prevention:** In Flutter, use const String.fromEnvironment('KEY_NAME') to retrieve secrets at compile time, and pass them during build using --dart-define=KEY_NAME=value. This keeps secrets out of the codebase and allows them to be managed via environment variables or CI/CD secrets.
