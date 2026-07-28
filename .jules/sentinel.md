## 2024-07-28 - Secure API Key Loading
**Vulnerability:** Hardcoded API keys (even as placeholders like 'YOUR_GEMINI_API_KEY_HERE') in source code.
**Learning:** Hardcoded placeholders can easily be accidentally overwritten with real keys and committed, exposing sensitive credentials.
**Prevention:** Always load API keys securely at compile time using `String.fromEnvironment()` with a `defaultValue` (e.g., `''`) to prevent local development build crashes, and pass them via the `--dart-define` flag during build/run commands.
