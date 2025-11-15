@echo off
echo ========================================
echo Starting Abdul Rauf Business Access App
echo ========================================
echo.

REM Check if Node.js is installed
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js is not installed!
    echo Please install Node.js from: https://nodejs.org/
    pause
    exit /b 1
)

REM Check if .env.local exists
if not exist .env.local (
    echo [WARNING] .env.local file not found!
    echo Please create it from .env.local.example
    echo.
    pause
    exit /b 1
)

REM Check if node_modules exists
if not exist node_modules (
    echo [INFO] Dependencies not installed. Running setup...
    call setup.bat
    echo.
)

echo [INFO] Starting development server...
echo App will be available at: http://localhost:3000
echo.
echo Press Ctrl+C to stop the server
echo.

call npm run dev

