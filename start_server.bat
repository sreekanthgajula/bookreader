@echo off
cd /d "%~dp0"
set PORT=8080
echo ===================================================
echo Starting Reader Server on http://localhost:%PORT%
echo ===================================================

:: Stop existing server on this port if already running
for /f "tokens=5" %%a in ('netstat -aon ^| findstr /r ":%PORT%\>" ^| findstr "LISTENING"') do (
    echo Port %PORT% is in use by PID %%a. Stopping it first...
    taskkill /F /PID %%a >nul 2>&1
)

:: Start Python HTTP Server in background
start "Reader-Server-Port-%PORT%" python -m http.server %PORT%

echo Server running at http://localhost:%PORT%
ping 127.0.0.1 -n 3 >nul
start http://localhost:%PORT%
