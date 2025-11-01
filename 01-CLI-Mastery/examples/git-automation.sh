#!/bin/bash

# Git Automation Script with Cursor AI
# Automates common git workflows with AI assistance
#
# NOTE: This is a conceptual workflow example. Cursor is an editor application,
# not a CLI tool. Adapt this workflow to use Cursor's Chat (Cmd/Ctrl + L)
# or Composer (Cmd/Ctrl + I) features. See ../../CURSOR-USAGE-NOTE.md
#
# Reference: https://cursor.com/docs/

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
echo ""
echo "Use Cursor Chat (Cmd/Ctrl + L) to generate commit message:"
echo "  Prompt: 'generate a clear, concise git commit message for these changes: $CHANGED_FILES'"
echo ""
read -p "Enter the commit message from Cursor: " COMMIT_MSG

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

