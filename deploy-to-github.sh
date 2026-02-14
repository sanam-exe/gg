#!/bin/bash

# Gaming Ghar - GitHub Deployment Script
# This script helps you quickly push your code to GitHub

echo "🎮 Gaming Ghar - GitHub Deployment Setup"
echo "=========================================="
echo ""

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install it first."
    exit 1
fi

# Check if we're in a git repo
if [ ! -d .git ]; then
    echo "❌ This is not a git repository. Run 'git init' first."
    exit 1
fi

echo "📋 Current git status:"
git status -short | head -10
echo ""

# Get GitHub username
echo "Enter your GitHub username (e.g., johndoe):"
read GITHUB_USERNAME

if [ -z "$GITHUB_USERNAME" ]; then
    echo "❌ GitHub username is required."
    exit 1
fi

# Get repository name
echo ""
echo "Enter repository name (default: gaming-ghar):"
read REPO_NAME
REPO_NAME=${REPO_NAME:-gaming-ghar}

# Configure git if not already configured
if [ -z "$(git config user.name)" ]; then
    echo ""
    echo "Configure Git:"
    echo "Enter your name:"
    read GIT_NAME
    echo "Enter your email:"
    read GIT_EMAIL
    
    git config --global user.name "$GIT_NAME"
    git config --global user.email "$GIT_EMAIL"
    echo "✅ Git configured"
fi

echo ""
echo "📦 Preparing repository..."

# Check if main branch exists, if not rename master
if ! git show-ref --verify --quiet refs/heads/main; then
    if git show-ref --verify --quiet refs/heads/master; then
        echo "Renaming 'master' to 'main'..."
        git branch -M main
    fi
fi

# Check if remote exists
if ! git remote get-url origin &> /dev/null; then
    echo "Adding remote repository..."
    REMOTE_URL="https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
    git remote add origin "$REMOTE_URL"
    echo "✅ Remote added: $REMOTE_URL"
else
    echo "✅ Remote already configured"
fi

echo ""
echo "📝 Staging files..."
git add .
echo "✅ Files staged"

echo ""
echo "Enter commit message (default: 'Update Gaming Ghar'):"
read COMMIT_MSG
COMMIT_MSG=${COMMIT_MSG:-"Update Gaming Ghar"}

echo "Creating commit..."
if git commit -m "$COMMIT_MSG"; then
    echo "✅ Commit created"
else
    echo "⚠️  Nothing to commit"
fi

echo ""
echo "🚀 Pushing to GitHub..."
echo "This may prompt you for GitHub credentials..."
echo ""

if git push -u origin main; then
    echo ""
    echo "✅ Successfully pushed to GitHub!"
    echo ""
    echo "📱 Your repository:"
    echo "   https://github.com/$GITHUB_USERNAME/$REPO_NAME"
    echo ""
    echo "Next steps:"
    echo "1. Visit GitHub repository settings"
    echo "2. Enable GitHub Pages (if frontend only)"
    echo "3. Choose deployment method (Heroku, DigitalOcean, AWS, etc.)"
    echo ""
    echo "For deployment guide, see: GITHUB_DEPLOYMENT.md"
else
    echo ""
    echo "❌ Failed to push. Check your credentials and try again."
    echo "Hint: Use Personal Access Token if 2FA is enabled"
    exit 1
fi

echo ""
echo "✨ Setup complete! Happy coding!"
