@echo off
REM Gaming Ghar - GitHub Deployment Script (Windows)
REM This script helps you quickly push your code to GitHub

setlocal enabledelayedexpansion

echo.
echo 🎮 Gaming Ghar - GitHub Deployment Setup
echo ==========================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Git is not installed. Please install it from https://git-scm.com/download/win
    pause
    exit /b 1
)

REM Check if we're in a git repo
if not exist .git (
    echo ❌ This is not a git repository. Run 'git init' first.
    pause
    exit /b 1
)

echo 📋 Current git status:
git status -short | find /v ""
echo.

REM Get GitHub username
set /p GITHUB_USERNAME="Enter your GitHub username (e.g., johndoe): "

if "!GITHUB_USERNAME!"=="" (
    echo ❌ GitHub username is required.
    pause
    exit /b 1
)

REM Get repository name
set "REPO_NAME=gaming-ghar"
set /p REPO_NAME="Enter repository name (default: gaming-ghar): "

echo.
echo 📦 Preparing repository...

REM Rename master to main if needed
git rev-parse --verify main >nul 2>&1
if %errorlevel% neq 0 (
    git rev-parse --verify master >nul 2>&1
    if %errorlevel% equ 0 (
        echo Renaming 'master' to 'main'...
        git branch -M main
    )
)

REM Check if remote exists and add if not
git remote get-url origin >nul 2>&1
if %errorlevel% neq 0 (
    echo Adding remote repository...
    set "REMOTE_URL=https://github.com/!GITHUB_USERNAME!/!REPO_NAME!.git"
    git remote add origin !REMOTE_URL!
    echo ✅ Remote added: !REMOTE_URL!
) else (
    echo ✅ Remote already configured
)

echo.
echo 📝 Staging files...
git add .
echo ✅ Files staged

echo.
set /p COMMIT_MSG="Enter commit message (press Enter for default): "
if "!COMMIT_MSG!"=="" (
    set "COMMIT_MSG=Update Gaming Ghar"
)

echo Creating commit...
git commit -m "!COMMIT_MSG!" >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Commit created
) else (
    echo ⚠️  Nothing to commit
)

echo.
echo 🚀 Pushing to GitHub...
echo This may prompt you for GitHub credentials...
echo.

git push -u origin main
if %errorlevel% equ 0 (
    echo.
    echo ✅ Successfully pushed to GitHub!
    echo.
    echo 📱 Your repository:
    echo    https://github.com/!GITHUB_USERNAME!/!REPO_NAME!
    echo.
    echo Next steps:
    echo 1. Visit GitHub repository settings
    echo 2. Enable GitHub Pages (if frontend only^)
    echo 3. Choose deployment method (Heroku, DigitalOcean, AWS, etc.^)
    echo.
    echo For deployment guide, see GITHUB_DEPLOYMENT.md
) else (
    echo.
    echo ❌ Failed to push. Check your credentials and try again.
    echo Hint: Use Personal Access Token if 2FA is enabled
)

echo.
echo ✨ Setup complete! Happy coding!
pause
