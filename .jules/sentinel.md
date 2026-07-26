## 2024-05-19 - Removed hardcoded API key placeholders

**Vulnerability:** Hardcoded API key dummy placeholders ('YOUR_GEMINI_API_KEY_HERE', 'YOUR_MUSIC_API_KEY_HERE') were committed to version control.
**Learning:** Hardcoding API keys (even dummy placeholders) increases the risk of keys being accidentally leaked, especially if developers later replace placeholders directly in source code rather than using environment configuration. This breaks the separation of config and code.
**Prevention:** Never commit API keys, placeholders, or secrets directly to source files. Securely load API keys at compile time using `String.fromEnvironment()` and pass them via the `--dart-define` flag during build/run commands.
