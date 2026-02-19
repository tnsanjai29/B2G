@echo off
echo ==========================================
echo      GOV-AID GitHub Setup Script
echo ==========================================
echo.

:: Check for internet connection
echo [1/5] Checking internet connection...
ping -n 1 github.com >nul
if errorlevel 1 (
    echo [ERROR] Could not connect to github.com.
    echo Please check your internet connection and try again.
    pause
    exit /b 1
)
echo Connected to internet.

:: Initialize Git
echo.
echo [2/5] Initializing Git repository...
if not exist .git (
    git init
)

:: Configure Remote
echo.
echo [3/5] Configuring remote 'origin'...
git remote remove origin 2>nul
git remote add origin https://github.com/tnsanjai29/B2Gserver.git

:: Add and Commit
echo.
echo [4/5] Saving changes...
git add .
git commit -m "Initial commit of GOV-AID project" || echo No changes to commit.

:: Push
echo.
echo [5/5] Pushing to GitHub...
echo.
echo [NOTE] You may be asked to sign in to GitHub in a browser window.
echo.
git branch -M main
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ==========================================
    echo      SUCCESS! Code pushed to GitHub.
    echo ==========================================
) else (
    echo.
    echo ==========================================
    echo      PUSH FAILED
    echo ==========================================
    echo Please check the error message above.
    echo If you see "remote contains work that you do not have locally",
    echo try running: git pull origin main --rebase
)
pause
