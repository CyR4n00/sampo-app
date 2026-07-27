
## 2024-07-27 - Hardcoded API Key Placeholders
**Vulnerability:** Hardcoded API key placeholders ('YOUR_GEMINI_API_KEY_HERE') in `main.dart` config, which can lead to accidental inclusion of real secrets in commits.
**Learning:** Even placeholder strings encourage developers to hardcode secrets locally, risking accidental exposure to version control.
**Prevention:** Use `String.fromEnvironment('KEY_NAME')` to load API keys securely at compile time. This forces keys to be passed via build flags (`--dart-define`) and prevents hardcoding in the source file.
