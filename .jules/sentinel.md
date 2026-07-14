## 2024-07-14 - Hardcoded API Keys in Flutter Initialization
**Vulnerability:** Found hardcoded placeholder strings ('YOUR_GEMINI_API_KEY_HERE', 'YOUR_MUSIC_API_KEY_HERE') meant for API keys directly in the `AiMusicGenerator` instantiation within `lib/main.dart`.
**Learning:** Hardcoding secrets or their placeholders in source code risks accidental exposure in public repositories or through decompilation.
**Prevention:** Always use `const String.fromEnvironment('KEY_NAME')` to load secrets securely at compile time. These should be passed during build/run using the `--dart-define=KEY_NAME=value` flag.
