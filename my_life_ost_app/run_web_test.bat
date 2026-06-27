@echo off
echo ===================================================
echo My Life OST - Web Preview Starter (for Windows)
echo ===================================================
echo.

where flutter >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo [ERROR] Flutter is not installed or not added to your PATH.
    echo Please install Flutter SDK first: https://docs.flutter.dev/get-started/install/windows
    pause
    goto :EOF
)

echo [INFO] Running 'flutter pub get' to install dependencies...
call flutter pub get

echo.
echo [INFO] Please enter your Gemini API Key.
echo (If you do not have one, press Enter to start without AI features)
set /p GEMINI_API_KEY="Gemini API Key: "

echo [INFO] Starting the Flutter app in Chrome for quick preview...
echo [INFO] Note: Some features like native iOS widgets will not work in the web preview.
echo.

call flutter run -d chrome --dart-define=GEMINI_API_KEY="%GEMINI_API_KEY%"

pause
