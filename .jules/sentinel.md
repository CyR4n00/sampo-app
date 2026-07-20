## 2024-05-18 - Hardcoded API Keys in Source Code
**Vulnerability:** GEMINI_API_KEY and MUSIC_API_KEY were hardcoded as placeholder strings in `lib/main.dart` and the `README.md` instructed users to hardcode their personal keys directly into the source file. This risks exposing sensitive keys if the repository is made public or shared.
**Learning:** Flutter applications should not have secrets committed to version control. They should be passed at compile/run time.
**Prevention:** Use `--dart-define` flag during `flutter run` or `flutter build` commands to pass secrets, and read them securely in Dart using `const String.fromEnvironment('KEY_NAME')`.
