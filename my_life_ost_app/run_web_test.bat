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
echo [INFO] Starting the Flutter app in Chrome for quick preview...
echo [INFO] Note: Some features like native iOS widgets will not work in the web preview.
echo.
echo [INFO] Please enter your API keys below (or leave blank if you do not have them yet)
set /p GEMINI_API_KEY="Gemini API Key: "
set /p MUSIC_API_KEY="Music API Key: "

call flutter run -d chrome --dart-define=GEMINI_API_KEY="%GEMINI_API_KEY%" --dart-define=MUSIC_API_KEY="%MUSIC_API_KEY%"

pause
