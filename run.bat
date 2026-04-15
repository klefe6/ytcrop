@echo off
setlocal
cd /d "%~dp0"

where python >nul 2>&1
if errorlevel 1 (
  echo Python was not found. Install Python from https://www.python.org/ and ensure "python" is on your PATH.
  pause
  exit /b 1
)

rem Same port as scripts/serve_youtube_cropper.ps1 and .vscode/tasks.json (5500).
set PORT=5500
echo.
echo  Bookmapwatch — local server
echo  URL:  http://127.0.0.1:%PORT%/youtube_cropper.html
echo  Keep this window open while you use the page. Press Ctrl+C to stop.
echo.

rem Open browser after ~2s so the server is listening (ping is a portable delay)
start "" cmd /c "ping -n 3 127.0.0.1 >nul && start http://127.0.0.1:%PORT%/youtube_cropper.html"

rem --bind 127.0.0.1 avoids flaky localhost / IPv6 resolution (ERR_EMPTY_RESPONSE).
python -m http.server %PORT% --bind 127.0.0.1
