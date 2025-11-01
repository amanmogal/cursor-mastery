# QA Engineer Agent - Best Practices

Tips for effectively using the QA Engineer Agent.

## Model Selection

**Recommended: GPT-4**
- Thorough and detail-oriented
- Excellent for comprehensive test coverage
- Good at identifying edge cases
- Strong test writing capabilities

**Alternative: Claude 3.5 Sonnet**
- Better for test strategy planning
- Good for analyzing test coverage
- Useful for security testing

## Prompt Structure

### Effective Prompts

```
✅ Good: "Write comprehensive unit tests for UserService.getUserById 
covering: success case, error cases, invalid inputs, and edge cases."

❌ Bad: "write tests"
```

### Include Test Requirements

```
✅ Good: "Write E2E tests for user registration: form validation, 
API calls, error handling, success flow, and accessibility."

❌ Bad: "test registration"
```

## Common Patterns

### Unit Test Pattern

```
Always request:
1. Happy path tests
2. Error case tests
3. Edge case tests
4. Boundary value tests
5. Mock external dependencies
6. Clear test descriptions
```

### Integration Test Pattern

```
Always request:
1. API endpoint tests
2. Database interaction tests
3. Error handling tests
4. Transaction tests
5. Authentication/authorization tests
```

### E2E Test Pattern

```
Always request:
1. Complete user flows
2. Error scenarios
3. Edge cases
4. Accessibility tests
5. Cross-browser tests (if applicable)
```

## Test-Driven Development

### Write Tests First

```bash
# Step 1: Write tests
cursor-agent "write tests for UserService.getUserById"

# Step 2: Implement to pass tests
cursor-agent "implement UserService.getUserById to pass these tests"
```

### Iterate on Tests

```bash
# Start with basic tests
cursor-agent "write basic tests for authentication"

# Add edge cases
cursor-agent "add edge case tests: invalid tokens, expired tokens, malformed tokens"

# Add security tests
cursor-agent "add security tests: SQL injection, XSS, CSRF"
```

## Test Coverage

### Request Coverage Analysis

```bash
cursor-agent "analyze test coverage for UserService and identify gaps"
```

### Improve Coverage

```bash
cursor-agent "write tests to improve coverage: focus on uncovered branches and error paths"
```

## Edge Case Discovery

### Request Edge Case Analysis

```bash
cursor-agent "identify edge cases for user profile update: empty fields, 
special characters, very long strings, unicode"
```

### Boundary Testing

```bash
cursor-agent "write boundary tests for age validation: negative numbers, 
zero, maximum value, very large numbers"
```

## Security Testing

### Always Request Security Tests

```
✅ Good: "Write tests for authentication including: SQL injection, 
XSS, CSRF protection, brute force protection"

❌ Bad: "test authentication"
```

### Security Review

```bash
cursor-agent "review this code for security vulnerabilities and 
write tests to verify security"
```

## Common Mistakes to Avoid

1. **Insufficient Coverage**: Request comprehensive test coverage
2. **Missing Edge Cases**: Always request edge case tests
3. **No Error Tests**: Always test error scenarios
4. **Poor Test Names**: Request descriptive test names
5. **Test Interdependencies**: Ensure tests are independent
6. **No Security Tests**: Always include security testing

## Workflow Recommendations

1. **Test First**: Write tests before or alongside code
2. **Comprehensive Coverage**: Cover all scenarios
3. **Edge Cases**: Always test edge cases and boundaries
4. **Security**: Include security tests
5. **Maintainability**: Write maintainable test code
6. **Documentation**: Use tests as documentation

## Integration Tips

### With Backend Agent

```bash
# Backend agent implements
cursor-agent --system-prompt @backend-developer-agent/system-prompt.md \
  "implement user API"

# QA agent tests
cursor-agent --system-prompt @qa-engineer-agent/system-prompt.md \
  "write comprehensive tests for user API"
```

### With Frontend Agent

```bash
# Frontend agent implements
cursor-agent --system-prompt @frontend-developer-agent/system-prompt.md \
  "create ProfileEdit component"

# QA agent tests
cursor-agent --system-prompt @qa-engineer-agent/system-prompt.md \
  "write tests for ProfileEdit: unit tests, integration tests, accessibility tests"
```

