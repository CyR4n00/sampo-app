## 2024-05-31 - Fix Hardcoded API Keys
**Vulnerability:** API keys (Gemini and Music API) were hardcoded in the source code (`main.dart`), posing a risk of accidental exposure if the code is committed to a public repository or shared.
**Learning:** Hardcoding secrets directly in the source code is a common, severe vulnerability, especially in MVP prototypes where developers might prioritize speed over security.
**Prevention:** Use `String.fromEnvironment()` in Dart/Flutter to securely load environment variables at compile time. Pass these variables during build/run using the `--dart-define` flag to ensure they remain outside the source code repository.
