## 2024-07-06 - Prevent Hardcoded API Keys in Source Code
**Vulnerability:** API keys (Gemini and MusicGen) were hardcoded directly in `lib/main.dart` and the README encouraged users to modify the source code to insert their keys.
**Learning:** Hardcoding secrets in version-controlled source code is a critical security risk. It exposes sensitive credentials if the repository is ever made public or shared.
**Prevention:** Use `const String.fromEnvironment('KEY_NAME')` to load secrets securely at compile-time in Flutter. Pass the keys during the build/run process using `--dart-define=KEY_NAME=value`.
