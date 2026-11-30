@echo off
set PORT=8080
echo ===================================================
echo Stopping Reader Server on port %PORT%...
echo ===================================================

set FOUND=0
for /f "tokens=5" %%a in ('netstat -aon ^| findstr /r ":%PORT%\>" ^| findstr "LISTENING"') do (
    echo Stopping process PID %%a...
    taskkill /F /PID %%a >nul 2>&1
    set FOUND=1
)

if "%FOUND%"=="1" (
    echo Server on port %PORT% has been stopped successfully.
) else (
    echo No active server was found on port %PORT%.
)
echo.
pause
