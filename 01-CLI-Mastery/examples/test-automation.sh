#!/bin/bash

# Test Automation Script with Cursor AI
# Automates test generation and execution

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
  for file in $MISSING_TESTS; do
    TEST_FILE="${file%.*}.test.ts"
    echo "Generating test for $file"
    cursor-agent --non-interactive "write comprehensive unit tests for $file. Include edge cases and error handling." > "$TEST_FILE"
  done
fi

# Run tests
echo "Running tests..."
if command -v npm &> /dev/null; then
  npm test
elif command -v yarn &> /dev/null; then
  yarn test
else
  echo "No test runner found"
  exit 1
fi

# If tests fail, attempt to fix
if [ $? -ne 0 ]; then
  echo "Tests failed. Attempting to fix..."
  cursor-agent --non-interactive "analyze test failures and fix the issues in the test files"
  
  # Run tests again
  echo "Re-running tests..."
  npm test || yarn test
fi

echo "Test automation completed"

