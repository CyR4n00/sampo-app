## 2026-06-18 - [CRITICAL] Prevent Hardcoded Secrets in Flutter via dart-define

**Vulnerability:** Found a pattern where developers were instructed to hardcode API keys (GEMINI_API_KEY, MUSIC_API_KEY) directly into `lib/main.dart` and `README.md`. This is a critical security risk as it leads to committing secrets to version control.

**Learning:** Flutter applications compile Dart code into the final binary/bundle. Hardcoding secrets in the source means they are included in the compiled artifact and version history. In Flutter, environment variables can be securely passed during compile/run time using the `--dart-define` flag.

**Prevention:** Use `const String.fromEnvironment('KEY_NAME')` in the Dart code to read these variables securely. Update any launch scripts (like `run_web_test.bat`) or CI/CD pipelines to pass these keys dynamically via the `--dart-define` flag instead of requiring developers to modify source code.
