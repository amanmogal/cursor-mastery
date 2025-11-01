# Test-Driven Development with Cursor

Write tests first, then implement code. Let tests guide AI implementation and ensure quality.

## TDD Cycle

The classic TDD cycle: Red → Green → Refactor

1. **Red**: Write a failing test
2. **Green**: Write minimal code to pass the test
3. **Refactor**: Improve code while keeping tests green
4. **Repeat**: Continue with next test

## Writing Tests First

### Step 1: Define Requirements

```bash
# Define what you want to build
REQUIREMENTS="UserService.getUserById(id) should:
- Return user when user exists
- Throw NotFoundError when user doesn't exist
- Throw ValidationError for invalid id
- Handle database errors gracefully"

cursor-agent "write comprehensive unit tests for these requirements: $REQUIREMENTS"
```

### Step 2: Write Tests

```bash
# QA agent writes tests
cursor-agent --model gpt-4 "write unit tests for UserService.getUserById(id). Include: success case, not found case, invalid input, and error handling."
```

**Generated test file:**

```typescript
describe('UserService.getUserById', () => {
  it('should return user when user exists', async () => {
    const user = await userService.getUserById('123');
    expect(user).toBeDefined();
    expect(user.id).toBe('123');
  });
  
  it('should throw NotFoundError when user does not exist', async () => {
    await expect(userService.getUserById('999')).rejects.toThrow(NotFoundError);
  });
  
  it('should throw ValidationError for invalid id', async () => {
    await expect(userService.getUserById('')).rejects.toThrow(ValidationError);
    await expect(userService.getUserById(null)).rejects.toThrow(ValidationError);
  });
  
  it('should handle database errors', async () => {
    // Mock database error
    mockDatabase.query.mockRejectedValue(new Error('Database error'));
    await expect(userService.getUserById('123')).rejects.toThrow(DatabaseError);
  });
});
```

### Step 3: Run Tests (Should Fail)

```bash
npm test
# All tests fail - implementation doesn't exist yet
```

## Implementing to Pass Tests

### Step 4: Implement Minimum Code

```bash
# Backend agent implements just enough to pass
cursor-agent --model claude-3.5-sonnet "implement UserService.getUserById(id) to pass the tests in tests/user-service.test.ts. Write minimal implementation."
```

### Step 5: Iterate Until Green

```bash
#!/bin/bash

MAX_ITERATIONS=10
ITERATION=0

while [ $ITERATION -lt $MAX_ITERATIONS ]; do
  echo "Iteration $((ITERATION + 1))"
  
  # Run tests
  if npm test 2>/dev/null; then
    echo "All tests passing!"
    break
  fi
  
  # Get test failures
  TEST_OUTPUT=$(npm test 2>&1)
  FAILURES=$(echo "$TEST_OUTPUT" | grep -A 5 "FAIL" | head -20)
  
  # Fix implementation
  cursor-agent "tests failing: $FAILURES. Fix UserService.getUserById to make all tests pass."
  
  ITERATION=$((ITERATION + 1))
done
```

## Refactoring Safely

Once tests pass, refactor with confidence.

### Step 6: Refactor

```bash
# Refactor while keeping tests green
cursor-agent "refactor UserService.getUserById to improve code quality: extract validation logic, improve error messages, optimize database query. Ensure all tests still pass."
```

### Verify Tests Still Pass

```bash
npm test
# Tests should still pass after refactoring
```

## Complete TDD Workflow

```bash
#!/bin/bash

FEATURE="UserService.getUserById"
TEST_FILE="tests/user-service.test.ts"
IMPL_FILE="src/services/user-service.ts"

# Step 1: Write tests
echo "Writing tests..."
cursor-agent --model gpt-4 "write comprehensive unit tests for $FEATURE"

# Step 2: Verify tests fail
echo "Running tests (should fail)..."
npm test || echo "Tests fail as expected (implementation doesn't exist)"

# Step 3: Implement
echo "Implementing feature..."
ITERATION=0
while [ $ITERATION -lt 10 ]; do
  if npm test 2>/dev/null; then
    echo "All tests passing!"
    break
  fi
  
  TEST_OUTPUT=$(npm test 2>&1)
  cursor-agent "fix implementation to pass tests: $TEST_OUTPUT"
  ITERATION=$((ITERATION + 1))
done

# Step 4: Refactor
echo "Refactoring..."
cursor-agent "refactor $IMPL_FILE to improve quality while keeping tests green"

# Step 5: Verify
npm test && echo "Refactoring successful - all tests still pass"
```

## Benefits of TDD with Cursor

### Quality Guarantee

Passing tests = working code. No guessing.

```bash
# You know it works because tests pass
npm test
# ✓ All tests passing = code works correctly
```

### Confidence Building

Understanding comes from seeing tests pass.

```bash
# See exactly what the code does
cursor-agent "explain what each test verifies and how the implementation satisfies it"
```

### Refactoring Safety

Tests prevent regressions during refactoring.

```bash
# Refactor with confidence
cursor-agent "refactor this code"
npm test  # If tests pass, refactoring is safe
```

### Documentation

Tests document expected behavior.

```bash
# Tests serve as documentation
cursor-agent "generate documentation from test cases explaining what this code does"
```

## TDD Patterns

### Test-First API Development

```bash
# Write API tests first
cursor-agent "write integration tests for POST /api/users endpoint: success case, validation errors, duplicate email handling"

# Implement API
cursor-agent "implement POST /api/users endpoint to pass these tests"
```

### Test-First Component Development

```bash
# Write component tests first
cursor-agent "write tests for ProfileEdit component: form validation, submit handling, error display"

# Implement component
cursor-agent "implement ProfileEdit component to pass these tests"
```

### Test-First Database Operations

```bash
# Write database tests first
cursor-agent "write tests for UserRepository.save(user): insert new user, update existing user, handle constraints"

# Implement repository
cursor-agent "implement UserRepository.save to pass these tests"
```

## Advanced TDD Techniques

### Property-Based Testing

```bash
# Generate test cases
cursor-agent "write property-based tests for UserService.validateEmail. Test: valid emails pass, invalid emails fail, edge cases handled"
```

### Mutation Testing

```bash
# Verify test quality
cursor-agent "analyze test coverage and suggest additional test cases to improve coverage"
```

### Test-Driven Refactoring

```bash
# Refactor with tests as safety net
cursor-agent "refactor this code while keeping all tests passing. Improve: readability, performance, maintainability"
```

## Common TDD Mistakes

### Writing Tests After Implementation

**Wrong:**
```bash
cursor-agent "implement feature"
cursor-agent "write tests for feature"  # Too late!
```

**Right:**
```bash
cursor-agent "write tests for feature"
cursor-agent "implement feature to pass tests"
```

### Writing Too Many Tests at Once

**Wrong:**
```bash
cursor-agent "write all tests for entire UserService class"
```

**Right:**
```bash
cursor-agent "write tests for UserService.getUserById"
# Implement and verify
cursor-agent "write tests for UserService.updateUser"
# Implement and verify
```

### Not Refactoring

**Wrong:**
```bash
# Stop after green phase
npm test  # Passes, but code is messy
```

**Right:**
```bash
npm test  # Passes
cursor-agent "refactor to improve code quality"
npm test  # Still passes, code is better
```

## Best Practices

1. **Write Tests First**: Always start with tests
2. **One Test at a Time**: Focus on one failing test
3. **Minimal Implementation**: Write just enough to pass
4. **Refactor Regularly**: Improve code quality
5. **Keep Tests Fast**: Fast feedback loop
6. **Test Behavior, Not Implementation**: Test what, not how
7. **Maintain Test Quality**: Keep tests clean and readable

## Next Steps

- Build real projects: [Building Real Projects](03-Building-Real-Projects.md)
- Master advanced techniques: [Advanced Techniques](04-Advanced-Techniques.md)

