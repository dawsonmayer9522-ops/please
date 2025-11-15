@echo off
echo ========================================
echo Refreshing PATH and Starting App
echo ========================================
echo.

REM Refresh PATH from registry
for /f "tokens=2*" %%A in ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v PATH 2^>nul') do set "SYSTEM_PATH=%%B"
set "PATH=%SYSTEM_PATH%"

REM Check if Node.js is now available
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js still not found in PATH!
    echo.
    echo Please:
    echo 1. Close this terminal completely
    echo 2. Open a NEW terminal/command prompt
    echo 3. Run this script again
    echo.
    echo OR manually add Node.js to PATH:
    echo - Find Node.js installation (usually C:\Program Files\nodejs)
    echo - Add it to System Environment Variables
    echo.
    pause
    exit /b 1
)

echo [OK] Node.js found!
node --version
npm --version
echo.

REM Change to project directory
cd /d "%~dp0"

REM Check if .env.local exists
if not exist .env.local (
    echo [WARNING] .env.local file not found!
    echo Creating from example...
    if exist .env.local.example (
        copy .env.local.example .env.local >nul
        echo [INFO] .env.local created. Please edit it with your Facebook credentials!
        echo.
    ) else (
        echo [ERROR] .env.local.example not found!
        pause
        exit /b 1
    )
)

REM Check if node_modules exists
if not exist node_modules (
    echo [INFO] Installing dependencies...
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo [ERROR] Installation failed!
        pause
        exit /b 1
    )
    echo.
)

echo [INFO] Starting development server...
echo.
echo ========================================
echo App will be available at:
echo http://localhost:3000
echo ========================================
echo.
echo Press Ctrl+C to stop the server
echo.

call npm run dev

