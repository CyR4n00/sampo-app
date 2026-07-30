## 2024-07-30 - Remove hardcoded API keys from config
**Vulnerability:** Hardcoded placeholder API keys ('YOUR_GEMINI_API_KEY_HERE', 'YOUR_MUSIC_API_KEY_HERE') were committed in `lib/main.dart`.
**Learning:** Even placeholder keys can pose a risk if real keys are accidentally committed in their place during local development, or if automated scrapers flag the repository. Flutter's `--dart-define` allows passing secrets securely at compile time.
**Prevention:** Use `const String.fromEnvironment('KEY_NAME', defaultValue: '')` to load API keys securely at compile-time instead of hardcoding any strings in the codebase.
