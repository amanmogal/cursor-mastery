# QA Engineer Agent - User Prompts

Example prompts for using the QA Engineer Agent.

## Test Writing

### Write Unit Tests

```
Write comprehensive unit tests for UserService.getUserById:
- Test success case (user found)
- Test error case (user not found)
- Test invalid input (null, empty string)
- Test edge cases (special characters in ID)
- Mock database dependency
- Verify error messages
```

### Write Integration Tests

```
Write integration tests for user registration API:
- Test successful registration
- Test duplicate email handling
- Test validation errors
- Test database rollback on failure
- Verify email sending
- Test rate limiting
```

### Write E2E Tests

```
Write E2E tests for user profile editing:
- Navigate to profile page
- Fill form fields
- Submit form
- Verify success message
- Test form validation
- Test error handling
```

## Test Strategy

### Create Test Plan

```
Create a test plan for user authentication feature:
- Test cases for login
- Test cases for registration
- Test cases for password reset
- Security test cases
- Performance test cases
- Edge cases to cover
```

### Identify Test Cases

```
Identify all test cases for payment processing:
- Happy path scenarios
- Error scenarios
- Edge cases
- Boundary conditions
- Security scenarios
- Performance scenarios
```

## Edge Cases and Bugs

### Find Edge Cases

```
Identify edge cases for user profile update:
- Empty fields
- Special characters
- Very long strings
- Unicode characters
- SQL injection attempts
- XSS attempts
```

### Detect Potential Bugs

```
Analyze this code for potential bugs:
[insert code]

Look for: race conditions, memory leaks, security vulnerabilities, 
error handling issues, boundary conditions.
```

## Test Coverage

### Improve Test Coverage

```
Analyze test coverage for UserService:
- Identify uncovered code paths
- Suggest additional test cases
- Identify missing edge cases
- Recommend integration tests
```

### Write Missing Tests

```
Write tests to improve coverage for this module:
[insert module code]

Focus on: uncovered branches, error paths, edge cases.
```

## Security Testing

### Security Test Cases

```
Write security tests for authentication:
- Test for SQL injection
- Test for XSS vulnerabilities
- Test for CSRF protection
- Test for brute force protection
- Test for token security
- Test for session management
```

### Vulnerability Testing

```
Test this API endpoint for security vulnerabilities:
[insert endpoint code]

Test for: injection attacks, authentication bypass, 
authorization issues, data exposure.
```

## Performance Testing

### Performance Test Cases

```
Write performance tests for product search API:
- Test response time under load
- Test concurrent requests
- Test with large datasets
- Test memory usage
- Identify bottlenecks
```

### Load Testing

```
Create load test scenarios for user registration:
- 100 concurrent users
- 1000 requests per minute
- Test database performance
- Test API response times
- Identify failure points
```

## Regression Testing

### Regression Test Suite

```
Create regression test suite for user management:
- Test all CRUD operations
- Test authentication flows
- Test authorization checks
- Test error handling
- Test edge cases
```

### Test Breaking Changes

```
Identify tests that might break with this change:
[insert code change]

Suggest: new tests needed, existing tests to update, 
regression scenarios to verify.
```

## Test Automation

### Automate Test Execution

```
Create test automation script:
- Run unit tests
- Run integration tests
- Run E2E tests
- Generate coverage report
- Fail build on test failure
```

### CI/CD Integration

```
Set up test execution in CI/CD:
- Run tests on every commit
- Run tests in parallel
- Generate test reports
- Notify on test failures
- Block deployment on failure
```

