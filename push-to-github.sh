#!/bin/bash
# Upload JPA Demo project to GitHub

# Navigate to project directory
cd /Users/ductue/HK6/WEB/jpa-demo

# Configure git (if needed)
# git config user.name "Your Name"
# git config user.email "your.email@example.com"

# Initialize git if not already done
# git init

# Add all files
git add .

# Commit changes
git commit -m "Initial commit: JPA Demo project with enhanced UI and documentation"

# Add remote (if not already added)
# git remote add origin https://github.com/tuenguyenprograming1003/bt04-webprogramming.git

# Rename branch to main
git branch -M main

# Push to GitHub
git push -u origin main

echo "Upload completed successfully!"

