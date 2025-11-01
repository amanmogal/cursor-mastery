#!/bin/bash

# Test Automation Script with Cursor AI
# Automates test generation and execution
#
# NOTE: This is a conceptual workflow example. Cursor is an editor application,
# not a CLI tool. Adapt this workflow to use Cursor's Chat (Cmd/Ctrl + L)
# or Composer (Cmd/Ctrl + I) features. See ../../CURSOR-USAGE-NOTE.md
#
# Reference: https://cursor.com/docs/

set -e

echo "Starting test automation..."

# Detect changed files
if [ -n "$CI" ]; then
  # In CI environment, test all files
  FILES_TO_TEST=$(find src -name "*.ts" -o -name "*.js" | grep -v node_modules)
else
  # In local environment, test changed files
  FILES_TO_TEST=$(git diff --name-only main...HEAD | grep -E '\.(ts|js)$' || echo "")
fi

if [ -z "$FILES_TO_TEST" ]; then
  echo "No files to test"
  exit 0
fi

echo "Files to test: $FILES_TO_TEST"

# Check for missing tests
MISSING_TESTS=""
for file in $FILES_TO_TEST; do
  TEST_FILE="${file%.*}.test.ts"
  if [ ! -f "$TEST_FILE" ]; then
    MISSING_TESTS="$MISSING_TESTS $file"
  fi
done

# Generate tests for files without tests
if [ -n "$MISSING_TESTS" ]; then
  echo "Generating tests for files without tests..."
  echo "Use Cursor Chat (Cmd/Ctrl + L) or Composer (Cmd/Ctrl + I) to generate tests:"
  for file in $MISSING_TESTS; do
    TEST_FILE="${file%.*}.test.ts"
    echo "  - Generate test for $file → $TEST_FILE"
    echo "    Prompt: 'write comprehensive unit tests for $file. Include edge cases and error handling.'"
  done
fi

# Determine test runner
TEST_RUNNER=""
if command -v npm &> /dev/null; then
  TEST_RUNNER="npm"
elif command -v yarn &> /dev/null; then
  TEST_RUNNER="yarn"
else
  echo "No test runner found"
  exit 1
fi

# Run tests
echo "Running tests..."
if ! $TEST_RUNNER test; then
  echo "Tests failed. Use Cursor Chat (Cmd/Ctrl + L) or Composer (Cmd/Ctrl + I) to fix:"
  echo "  Prompt: 'analyze test failures and fix the issues in the test files'"
  echo ""
  echo "After fixing, the script will re-run tests..."
  read -p "Press Enter after you've fixed the tests in Cursor..."
  
  # Run tests again with the same runner
  echo "Re-running tests..."
  if ! $TEST_RUNNER test; then
    echo "Tests still failing after fix attempt"
    exit 1
  fi
fi

echo "Test automation completed"

