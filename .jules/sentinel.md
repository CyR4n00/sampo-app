## 2024-06-28 - Securely Loading API Keys at Compile Time

**Vulnerability:** Hardcoded API keys (GEMINI_API_KEY and MUSIC_API_KEY) found in the source code (`lib/main.dart`). Hardcoded secrets can be easily extracted from source control or compiled binaries, potentially leading to unauthorized access and financial loss or data breaches.
**Learning:** API keys should never be hardcoded directly into the application source code.
**Prevention:** Use `const String.fromEnvironment('API_KEY', defaultValue: '')` to securely load API keys at compile time. Keys are passed to the build/run process via the `--dart-define` flag (e.g., `--dart-define=GEMINI_API_KEY=your_key`), avoiding exposure in the codebase.
