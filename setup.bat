@echo off
REM SEO Agent Setup Script for Windows

echo.
echo ============================================================
echo  SEO Agent Setup
echo ============================================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python is not installed or not in PATH
    echo Please install Python 3.9+ from https://python.org
    pause
    exit /b 1
)

echo ✅ Python found
python --version

REM Create virtual environment
echo.
echo Creating virtual environment...
python -m venv venv

if errorlevel 1 (
    echo ❌ Failed to create virtual environment
    pause
    exit /b 1
)

echo ✅ Virtual environment created

REM Activate virtual environment
echo.
echo Activating virtual environment...
call venv\Scripts\activate.bat

echo ✅ Virtual environment activated

REM Install dependencies
echo.
echo Installing dependencies...
pip install -r requirements.txt

if errorlevel 1 (
    echo ❌ Failed to install dependencies
    pause
    exit /b 1
)

echo ✅ Dependencies installed

REM Create .env file if it doesn't exist
if not exist ".env" (
    echo.
    echo Creating .env file...
    copy .env.example .env
    echo ✅ .env file created
    echo.
)

REM Create data directories
echo.
echo Creating data directories...
if not exist "data\memory" mkdir data\memory
echo ✅ Data directories created

echo.
echo ============================================================
echo  Setup Complete! 🎉
echo ============================================================
echo.
echo ⭐ CRITICAL NEXT STEP:
echo.
echo 1. GET YOUR FREE API KEY:
echo    📍 Go to: https://console.groq.com
echo    📍 Sign up (free)
echo    📍 Copy your API key
echo.
echo 2. EDIT .env FILE:
echo    📍 Open: .env (in this directory)
echo    📍 Find this line:
echo       GROQ_API_KEY=your_groq_api_key_here
echo    📍 Replace with your actual key:
echo       GROQ_API_KEY=gsk_XXXXXXXX...
echo.
echo 3. SAVE AND RUN:
echo    📍 Save the .env file
echo    📍 Run: run_all.bat
echo.
echo ============================================================
echo.
pause
