## 2024-07-08 - Securely Load Secrets at Compile Time
**Vulnerability:** API keys for Gemini and MusicGen were hardcoded as placeholder strings ('YOUR_GEMINI_API_KEY_HERE') in `lib/main.dart`, which runs the risk of developers accidentally committing real keys if they replace the placeholders directly.
**Learning:** Hardcoded placeholders often lead to real keys being checked into version control. Flutter allows compile-time variables via `--dart-define` which is much safer.
**Prevention:** Use `String.fromEnvironment('KEY_NAME', defaultValue: '')` to inject secrets securely during the build process instead of keeping them in source code.
