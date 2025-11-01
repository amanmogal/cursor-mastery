#!/bin/bash

# Code Review Pipeline Script with Cursor AI
# Automates code review process for pull requests

set -e

BRANCH_NAME=${1:-$(git rev-parse --abbrev-ref HEAD)}
BASE_BRANCH=${2:-main}

echo "Code Review Pipeline"
echo "Branch: $BRANCH_NAME"
echo "Base: $BASE_BRANCH"

# Get changed files
CHANGED_FILES=$(git diff --name-only $BASE_BRANCH...$BRANCH_NAME)

if [ -z "$CHANGED_FILES" ]; then
  echo "No changes to review"
  exit 0
fi

echo "Changed files:"
echo "$CHANGED_FILES"

# Create review report
REVIEW_REPORT="code-review-$(date +%Y%m%d-%H%M%S).md"

echo "# Code Review Report" > "$REVIEW_REPORT"
echo "Generated: $(date)" >> "$REVIEW_REPORT"
echo "Branch: $BRANCH_NAME" >> "$REVIEW_REPORT"
echo "" >> "$REVIEW_REPORT"

# Run AI code review
echo "Running AI code review..."
cursor-agent --non-interactive "Review these files for code quality, security issues, performance problems, and best practices: $CHANGED_FILES. Provide detailed feedback with specific suggestions." >> "$REVIEW_REPORT"

# Check for security issues
echo "" >> "$REVIEW_REPORT"
echo "## Security Analysis" >> "$REVIEW_REPORT"
cursor-agent --non-interactive "Analyze these files for security vulnerabilities: $CHANGED_FILES" >> "$REVIEW_REPORT"

# Check for performance issues
echo "" >> "$REVIEW_REPORT"
echo "## Performance Analysis" >> "$REVIEW_REPORT"
cursor-agent --non-interactive "Analyze these files for performance issues and optimization opportunities: $CHANGED_FILES" >> "$REVIEW_REPORT"

# Generate summary
echo "" >> "$REVIEW_REPORT"
echo "## Summary" >> "$REVIEW_REPORT"
cursor-agent --non-interactive "Create a summary of the code review findings from the above review" >> "$REVIEW_REPORT"

echo "Review report generated: $REVIEW_REPORT"

# Display summary
echo ""
echo "=== Review Summary ==="
tail -20 "$REVIEW_REPORT"

# Exit with error if critical issues found (you can customize this logic)
if grep -qi "critical\|security\|vulnerability" "$REVIEW_REPORT"; then
  echo ""
  echo "WARNING: Critical issues found in review"
  exit 1
fi

