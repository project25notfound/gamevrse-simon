#!/bin/bash
# Deploy Simon to GitHub - Run this from simon404 folder

echo "🚀 Deploying Simon to GitHub..."
echo ""

# Check if we're in the right directory
if [ ! -f "server.js" ]; then
    echo "❌ Error: Please run this script from the simon404 folder"
    exit 1
fi

# Initialize git if not already
if [ ! -d ".git" ]; then
    echo "📦 Initializing git repository..."
    git init
fi

# Add all files
echo "📝 Adding files..."
git add .

# Commit
echo "💾 Committing..."
git commit -m "Initial commit - Simon game ready for deployment"

# Set branch to main
echo "🌿 Setting branch to main..."
git branch -M main

# Add remote (update this URL if needed)
echo "🔗 Adding remote..."
git remote add origin https://github.com/project25notfound/gamevrse-simon.git 2>/dev/null || git remote set-url origin https://github.com/project25notfound/gamevrse-simon.git

# Push
echo "⬆️ Pushing to GitHub..."
git push -u origin main

echo ""
echo "✅ Done! Simon is now on GitHub"
echo "📍 Next: Deploy on Render.com"
echo "   1. Go to https://dashboard.render.com"
echo "   2. Click 'New +' → 'Web Service'"
echo "   3. Connect your gamevrse-simon repository"
echo "   4. Use these settings:"
echo "      - Build: npm install"
echo "      - Start: node server.js"
echo "      - Plan: Free"
echo ""
