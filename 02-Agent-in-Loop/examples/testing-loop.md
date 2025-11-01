# Testing Loop Example

This example demonstrates a test-driven development (TDD) loop using agent assistance.

## Scenario

Implement a new feature using TDD: write tests first, then implement code to pass tests.

## TDD Workflow

### Step 1: Write Tests First

```bash
# QA agent writes tests for the feature
cursor-agent --model gpt-4 "write comprehensive unit tests for a UserService.getUserById(id) method. Include: success case, not found case, invalid input case, error handling."
```

**Generated test file: `tests/user-service.test.ts`:**

```typescript
describe('UserService.getUserById', () => {
  it('should return user when user exists', async () => {
    // Test implementation
  });
  
  it('should throw NotFoundError when user does not exist', async () => {
    // Test implementation
  });
  
  it('should throw ValidationError for invalid id', async () => {
    // Test implementation
  });
  
  it('should handle database errors', async () => {
    // Test implementation
  });
});
```

### Step 2: Run Tests (Should Fail)

```bash
# Run tests - they should fail since implementation doesn't exist
npm test
```

**Expected:** All tests fail with "Method not implemented" or similar errors.

### Step 3: Implement Minimum Code to Pass Tests

```bash
# Backend agent implements just enough to pass tests
cursor-agent --model claude-3.5-sonnet "implement UserService.getUserById(id) method to pass the tests in tests/user-service.test.ts. Write minimal implementation."
```

### Step 4: Iterate Until All Tests Pass

```bash
#!/bin/bash

MAX_ITERATIONS=10
ITERATION=0

while [ $ITERATION -lt $MAX_ITERATIONS ]; do
  echo "Iteration $((ITERATION + 1))"
  
  # Run tests
  TEST_OUTPUT=$(npm test 2>&1)
  TEST_EXIT=$?
  
  if [ $TEST_EXIT -eq 0 ]; then
    echo "All tests passing!"
    break
  fi
  
  # Extract failing test information
  FAILING_TESTS=$(echo "$TEST_OUTPUT" | grep -E "FAIL|failing" | head -5)
  
  echo "Tests failing. Fixing implementation..."
  cursor-agent "tests are failing: $FAILING_TESTS. Fix the UserService.getUserById implementation to make these tests pass."
  
  ITERATION=$((ITERATION + 1))
done

if [ $ITERATION -eq $MAX_ITERATIONS ]; then
  echo "Max iterations reached. Review manually."
  exit 1
fi
```

## Complete TDD Loop Script

```bash
#!/bin/bash

set -e

FEATURE="UserService.getUserById"
TEST_FILE="tests/user-service.test.ts"
IMPLEMENTATION_FILE="src/services/user-service.ts"
STATE_FILE=".tdd-state.json"

# Initialize state
cat > "$STATE_FILE" << EOF
{
  "feature": "$FEATURE",
  "phase": "write-tests",
  "iterations": 0,
  "testsWritten": false,
  "implementationComplete": false
}
EOF

# Phase 1: Write Tests
echo "Phase 1: Writing tests..."
cursor-agent --model gpt-4 "write comprehensive unit tests for $FEATURE. Include success cases, error cases, edge cases, and validation."

# Verify tests exist
if [ ! -f "$TEST_FILE" ]; then
  echo "Error: Test file not created"
  exit 1
fi

# Update state
cat > "$STATE_FILE" << EOF
{
  "feature": "$FEATURE",
  "phase": "implement",
  "iterations": 0,
  "testsWritten": true,
  "implementationComplete": false
}
EOF

# Phase 2: Implement and Iterate
echo "Phase 2: Implementing feature..."
ITERATION=0
MAX_ITERATIONS=10

while [ $ITERATION -lt $MAX_ITERATIONS ]; do
  echo "Iteration $((ITERATION + 1))"
  
  # Run tests
  if npm test 2>/dev/null; then
    echo "All tests passing!"
    
    # Update state
    cat > "$STATE_FILE" << EOF
{
  "feature": "$FEATURE",
  "phase": "complete",
  "iterations": $ITERATION,
  "testsWritten": true,
  "implementationComplete": true
}
EOF
    break
  fi
  
  # Get test failures
  TEST_OUTPUT=$(npm test 2>&1)
  FAILURES=$(echo "$TEST_OUTPUT" | grep -A 5 "FAIL\|failing" | head -20)
  
  echo "Tests failing. Analyzing failures..."
  cursor-agent "tests are failing: $FAILURES. Fix the implementation in $IMPLEMENTATION_FILE to make all tests pass."
  
  ITERATION=$((ITERATION + 1))
  
  # Update state
  cat > "$STATE_FILE" << EOF
{
  "feature": "$FEATURE",
  "phase": "implement",
  "iterations": $ITERATION,
  "testsWritten": true,
  "implementationComplete": false
}
EOF
done

if [ $ITERATION -eq $MAX_ITERATIONS ]; then
  echo "Max iterations reached. Manual review required."
  exit 1
fi

# Phase 3: Refactor (Optional)
echo "Phase 3: Refactoring (if needed)..."
read -p "Refactor code while keeping tests green? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
  cursor-agent "refactor $IMPLEMENTATION_FILE to improve code quality while keeping all tests passing"
  
  # Verify tests still pass
  if ! npm test; then
    echo "Refactoring broke tests. Reverting..."
    git checkout "$IMPLEMENTATION_FILE"
  fi
fi

echo "TDD cycle complete!"
```

## Test Coverage Loop

```bash
#!/bin/bash

TARGET_COVERAGE=80
CURRENT_COVERAGE=0

echo "Target coverage: ${TARGET_COVERAGE}%"

while [ "$CURRENT_COVERAGE" -lt "$TARGET_COVERAGE" ]; do
  # Get current coverage
  npm run test:coverage > coverage-report.txt
  CURRENT_COVERAGE=$(grep -E "All files" coverage-report.txt | awk '{print $4}' | sed 's/%//' | cut -d. -f1)
  
  echo "Current coverage: ${CURRENT_COVERAGE}%"
  
  if [ "$CURRENT_COVERAGE" -ge "$TARGET_COVERAGE" ]; then
    echo "Target coverage achieved!"
    break
  fi
  
  # Find uncovered lines
  UNCOVERED=$(grep -E "uncovered" coverage-report.txt | head -10)
  
  # Write tests for uncovered code
  cursor-agent "write tests to cover these uncovered lines: $UNCOVERED"
  
  # Run tests
  npm test
done
```

## Regression Testing Loop

```bash
#!/bin/bash

# Run full test suite
npm test

if [ $? -ne 0 ]; then
  echo "Tests failing. Identifying regressions..."
  
  # Get failing tests
  FAILING_TESTS=$(npm test 2>&1 | grep -E "FAIL|failing" | head -10)
  
  # Analyze what changed
  CHANGED_FILES=$(git diff --name-only HEAD~1)
  
  # Fix regressions
  cursor-agent "these tests are failing after changes to $CHANGED_FILES: $FAILING_TESTS. Fix the regressions while maintaining the new functionality."
  
  # Verify fix
  npm test
fi
```

## Key Features

1. **Tests First**: Write tests before implementation
2. **Red-Green-Refactor**: Classic TDD cycle
3. **Iterative**: Fix one failing test at a time
4. **Coverage Tracking**: Monitor and improve coverage
5. **Regression Prevention**: Catch regressions early

## Benefits

- **Quality**: Tests ensure correct implementation
- **Confidence**: Passing tests = working code
- **Documentation**: Tests document expected behavior
- **Refactoring Safety**: Tests prevent breaking changes
- **Regression Prevention**: Catch bugs early

## Best Practices

1. **Write Tests First**: Always start with tests
2. **Minimal Implementation**: Implement just enough to pass
3. **Iterate Quickly**: Short feedback loops
4. **Maintain Coverage**: Keep coverage high
5. **Refactor Safely**: Use tests to guide refactoring

