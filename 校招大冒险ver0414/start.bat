@echo off
cd /d "%~dp0"

echo Cleaning up old servers on port 8088...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr :8088 ^| findstr LISTENING') do (
    taskkill /F /PID %%a >nul 2>&1
)
timeout /t 1 /nobreak >nul

echo ========================================
echo   Campus Recruitment Adventure 0414
echo ========================================
echo.
echo Starting game server...
echo Port: 8088
echo.
echo Open in browser: http://localhost:8088
echo.
echo Press Ctrl+C to stop
echo ========================================
echo.

python start_server.py
pause
