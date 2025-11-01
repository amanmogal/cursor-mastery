#!/bin/bash

# Git Automation Script with Cursor AI
# Automates common git workflows with AI assistance

set -e

BRANCH_NAME=$(git rev-parse --abbrev-ref HEAD)
CHANGED_FILES=$(git diff --name-only HEAD)

echo "Current branch: $BRANCH_NAME"
echo "Changed files: $CHANGED_FILES"

# Stage all changes
echo "Staging changes..."
git add .

# Generate commit message using Cursor AI
echo "Generating commit message with AI..."
COMMIT_MSG=$(cursor-agent --non-interactive "generate a clear, concise git commit message for these changes: $CHANGED_FILES")

# Clean up commit message (remove quotes if present)
COMMIT_MSG=$(echo "$COMMIT_MSG" | sed 's/^"//;s/"$//' | head -1)

echo "Generated commit message: $COMMIT_MSG"

# Ask for confirmation
read -p "Commit with this message? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
  git commit -m "$COMMIT_MSG"
  echo "Changes committed successfully"
else
  echo "Commit cancelled"
  exit 1
fi

# Optionally push to remote
read -p "Push to remote? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
  git push origin "$BRANCH_NAME"
  echo "Pushed to remote"
fi

