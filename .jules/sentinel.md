## 2024-07-25 - Hardcoded API Key Placeholders
**Vulnerability:** Hardcoded API key placeholders (`YOUR_GEMINI_API_KEY_HERE`, `YOUR_MUSIC_API_KEY_HERE`) were found in `lib/main.dart` which could lead to accidental commitment of real API keys or build-time exposure.
**Learning:** In Flutter, even placeholders can be dangerous if they are replaced with real keys before commit. It's safer to read keys securely at compile time.
**Prevention:** Use `String.fromEnvironment('KEY_NAME')` to load API keys at compile time and pass them during build/run commands via the `--dart-define` flag. Never hardcode keys in the source file.
