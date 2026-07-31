## 2024-06-25 - Hardcoded API keys
**Vulnerability:** API keys (Gemini and Music API) were hardcoded as dummy strings in `lib/main.dart` ('YOUR_GEMINI_API_KEY_HERE', 'YOUR_MUSIC_API_KEY_HERE').
**Learning:** Dummy strings in public repositories, while not immediately exploitable, promote a bad practice of hardcoding secrets and can be accidentally replaced with real keys by developers before committing.
**Prevention:** Always securely load API keys at compile time using `String.fromEnvironment()` with a `defaultValue: ''` to prevent local development build crashes, and pass them via the `--dart-define` flag during builds/tests.
