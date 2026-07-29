## 2024-05-24 - API Key Hardcoding Placeholders
**Vulnerability:** README and code contained hardcoded placeholder strings for API keys (e.g. `'YOUR_GEMINI_API_KEY_HERE'`), instructing users to replace them directly in the source code.
**Learning:** This pattern encourages developers to embed their actual secrets into `lib/main.dart`, which is tracked by version control, leading to potential secret leakage when pushed to remote repositories.
**Prevention:** Use `const String.fromEnvironment('API_KEY_NAME', defaultValue: '')` to inject secrets at compile/run time via the `--dart-define` flag. Provide build scripts (like `.bat` or `.sh`) where developers can export or pass these variables without modifying tracked code.
