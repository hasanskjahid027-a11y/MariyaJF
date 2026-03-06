@echo off
echo ========================================
echo   Student Course Registration System
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python from https://www.python.org/downloads/
    pause
    exit /b 1
)

REM Check if Flask is installed
pip show flask >nul 2>&1
if errorlevel 1 (
    echo Installing Flask and dependencies...
    pip install -r requirements.txt
)

echo Starting server...
echo.
echo The application will open at: http://localhost:5000
echo.
echo Press Ctrl+C to stop the server
echo.
set FLASK_DEBUG=false
python app.py
pause

