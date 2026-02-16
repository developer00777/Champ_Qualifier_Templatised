#!/bin/bash

# Railway Deployment Script
# This script helps you prepare and deploy to Railway

set -e

echo "🚂 Railway Deployment Helper"
echo "================================"
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "❌ Error: Git repository not initialized"
    echo "Run: git init"
    exit 1
fi

# Check if changes are committed
if [[ -n $(git status -s) ]]; then
    echo "⚠️  Warning: You have uncommitted changes"
    echo ""
    echo "Current status:"
    git status -s
    echo ""
    read -p "Do you want to commit these changes? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git add .
        read -p "Enter commit message: " commit_msg
        git commit -m "$commit_msg"
        echo "✅ Changes committed"
    else
        echo "⚠️  Proceeding with uncommitted changes..."
    fi
fi

echo ""
echo "📋 Pre-deployment Checklist:"
echo "----------------------------"
echo ""

# Check for required files
echo -n "✓ Checking railway.yaml... "
if [ -f railway.yaml ]; then
    echo "Found!"
else
    echo "Missing!"
    exit 1
fi

echo -n "✓ Checking Dockerfiles... "
if [ -f Dockerfile.backend ] && [ -f Dockerfile.frontend ]; then
    echo "Found!"
else
    echo "Missing!"
    exit 1
fi

echo -n "✓ Checking .env.railway template... "
if [ -f .env.railway ]; then
    echo "Found!"
else
    echo "Missing!"
    exit 1
fi

echo ""
echo "✅ All required files present"
echo ""

# Check Railway CLI
echo "🔍 Checking Railway CLI..."
if command -v railway &> /dev/null; then
    echo "✅ Railway CLI installed"
    railway --version
else
    echo "❌ Railway CLI not installed"
    echo ""
    read -p "Do you want to install Railway CLI? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        npm install -g @railway/cli
        echo "✅ Railway CLI installed"
    else
        echo "ℹ️  You can install it later with: npm install -g @railway/cli"
    fi
fi

echo ""
echo "📝 Next Steps:"
echo "-------------"
echo ""
echo "1. Push your code to GitHub:"
echo "   git push origin main"
echo ""
echo "2. Login to Railway:"
echo "   railway login"
echo ""
echo "3. Create new project:"
echo "   railway init"
echo ""
echo "4. Deploy:"
echo "   railway up"
echo ""
echo "Or deploy via Railway Dashboard:"
echo "   https://railway.app/new"
echo ""
echo "5. Set environment variables from .env.railway"
echo ""
echo "📖 For detailed instructions, see: RAILWAY_DEPLOYMENT.md"
echo ""

read -p "Do you want to push to GitHub now? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    # Check if remote exists
    if git remote | grep -q origin; then
        git push origin $(git branch --show-current)
        echo "✅ Pushed to GitHub"
    else
        echo "❌ No git remote found"
        echo "Add remote with: git remote add origin <your-repo-url>"
    fi
fi

echo ""
echo "🎉 Ready for Railway deployment!"
echo ""
