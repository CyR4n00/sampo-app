## 2024-06-03 - Secure API Key Loading via Environment
**Vulnerability:** Hardcoded Gemini and Music API keys in my_life_ost_app/lib/main.dart.
**Learning:** Hardcoded keys are exposed in version control and binaries. Dart's String.fromEnvironment allows secure compile-time injection via --dart-define.
**Prevention:** Use String.fromEnvironment() for all sensitive keys instead of hardcoding default fallback strings.
