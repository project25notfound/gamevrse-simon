@echo off
REM Deploy Simon to GitHub - Run this from simon404 folder

echo 🚀 Deploying Simon to GitHub...
echo.

REM Check if we're in the right directory
if not exist "server.js" (
    echo ❌ Error: Please run this script from the simon404 folder
    exit /b 1
)

REM Initialize git if not already
if not exist ".git" (
    echo 📦 Initializing git repository...
    git init
)

REM Add all files
echo 📝 Adding files...
git add .

REM Commit
echo 💾 Committing...
git commit -m "Initial commit - Simon game ready for deployment"

REM Set branch to main
echo 🌿 Setting branch to main...
git branch -M main

REM Add remote
echo 🔗 Adding remote...
git remote add origin https://github.com/project25notfound/gamevrse-simon.git 2>nul
if errorlevel 1 git remote set-url origin https://github.com/project25notfound/gamevrse-simon.git

REM Push
echo ⬆️ Pushing to GitHub...
git push -u origin main

echo.
echo ✅ Done! Simon is now on GitHub
echo 📍 Next: Deploy on Render.com
echo    1. Go to https://dashboard.render.com
echo    2. Click 'New +' -^> 'Web Service'
echo    3. Connect your gamevrse-simon repository
echo    4. Use these settings:
echo       - Build: npm install
echo       - Start: node server.js
echo       - Plan: Free
echo.
pause
