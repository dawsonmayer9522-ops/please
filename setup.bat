@echo off
echo ========================================
echo Abdul Rauf Business Access - Setup
echo ========================================
echo.

REM Check if Node.js is installed
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js is not installed!
    echo.
    echo Please install Node.js from: https://nodejs.org/
    echo After installation, restart this script.
    echo.
    pause
    exit /b 1
)

echo [OK] Node.js is installed
node --version
npm --version
echo.

REM Check if .env.local exists
if not exist .env.local (
    echo [INFO] Creating .env.local from example...
    copy .env.local.example .env.local >nul
    echo [WARNING] Please edit .env.local and add your Facebook App credentials!
    echo.
) else (
    echo [OK] .env.local file exists
    echo.
)

echo [INFO] Installing dependencies...
call npm install

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo Setup Complete!
    echo ========================================
    echo.
    echo Next steps:
    echo 1. Edit .env.local and add your Facebook App ID and Secret
    echo 2. Configure Facebook App redirect URI: http://localhost:3000/api/auth/facebook/callback
    echo 3. Run: npm run dev
    echo.
) else (
    echo.
    echo [ERROR] Installation failed!
    echo.
)

pause

