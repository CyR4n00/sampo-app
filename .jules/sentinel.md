## 2024-07-11 - Removed Hardcoded Secrets in main.dart
**Vulnerability:** Hardcoded `geminiApiKey` and `musicApiKey` found directly in `my_life_ost_app/lib/main.dart`.
**Learning:** Storing secrets as plaintext strings in the source code can easily expose them if the code is uploaded to a public repository, decompiled, or logged.
**Prevention:** Always use secure compile-time configuration management. For Flutter, use `const String.fromEnvironment('KEY_NAME')` combined with the `--dart-define` build flag to pass API keys without hardcoding them in the source.
