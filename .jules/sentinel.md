## 2024-05-24 - Hardcoded Secrets in Source Code
**Vulnerability:** Found `YOUR_GEMINI_API_KEY_HERE` hardcoded as the fallback string in `lib/main.dart` which could expose valid API keys if users accidentally commit them directly.
**Learning:** In Flutter, committing hardcoded secrets directly in source files is a very common mistake for prototypes but presents a high risk when source is pushed to a repository. The configuration `String.fromEnvironment()` works well for compiling with external variables.
**Prevention:** Use `--dart-define` at compile time and access variables via `const String.fromEnvironment('KEY', defaultValue: '')`. Never place actual API keys or fallback keys resembling actual ones into the codebase. Instead, pass configuration secrets into the build scripts.
