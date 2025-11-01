# Backend Developer Agent - Best Practices

Tips for effectively using the Backend Developer Agent.

## Model Selection

**Recommended: Claude 3.5 Sonnet**
- Best for complex logic and reasoning
- Excellent for API design and architecture
- Strong database query optimization
- Good security awareness

**Alternative: GPT-4**
- Good for straightforward implementations
- Fast response times
- Useful for simpler CRUD operations

## Prompt Structure

### Effective Prompts

```
✅ Good: "Implement GET /api/users/:id endpoint with error handling, 
validation, and authentication. Return 404 if user not found."

❌ Bad: "make api endpoint"
```

### Include Context

```
✅ Good: "Based on existing user-service.ts pattern, implement 
product-service.ts with similar structure."

❌ Bad: "implement product service"
```

## Common Patterns

### API Endpoint Pattern

```
Always request:
1. Input validation
2. Error handling
3. Authentication/authorization
4. Proper HTTP status codes
5. Response formatting
6. API documentation
```

### Database Operation Pattern

```
Always request:
1. Transaction handling (if needed)
2. Error handling
3. Query optimization
4. Index considerations
5. Migration files
```

### Authentication Pattern

```
Always request:
1. Password hashing
2. Token generation/validation
3. Error handling
4. Security best practices
5. Token expiration
```

## Iterative Development

### Start Simple, Then Expand

```bash
# Step 1: Basic endpoint
cursor-agent "implement GET /api/users endpoint"

# Step 2: Add validation
cursor-agent "add input validation to GET /api/users"

# Step 3: Add error handling
cursor-agent "add comprehensive error handling to GET /api/users"

# Step 4: Add authentication
cursor-agent "add JWT authentication to GET /api/users"
```

## Code Review with Agent

### Review Before Committing

```bash
# Have agent review code
cursor-agent "review this API endpoint for: security issues, 
performance problems, error handling, and best practices"
```

## Testing Strategy

### Write Tests Alongside Code

```bash
# Implement and test together
cursor-agent "implement user service and write comprehensive tests"
```

### Test Edge Cases

```bash
# Request edge case coverage
cursor-agent "write tests covering: invalid inputs, edge cases, 
error conditions, and boundary values"
```

## Security Considerations

### Always Mention Security

```
✅ Good: "Implement user registration with secure password hashing 
and input validation"

❌ Bad: "create user registration"
```

### Request Security Review

```bash
cursor-agent "review this authentication implementation for 
security vulnerabilities"
```

## Performance Optimization

### Request Performance Analysis

```bash
cursor-agent "analyze this endpoint for performance issues and 
suggest optimizations"
```

### Database Optimization

```bash
cursor-agent "optimize this database query and suggest indexes"
```

## Common Mistakes to Avoid

1. **Not Specifying Error Handling**: Always request error handling
2. **Skipping Validation**: Always request input validation
3. **Ignoring Security**: Always consider security implications
4. **No Testing**: Request tests alongside implementation
5. **Poor API Design**: Specify RESTful conventions
6. **No Documentation**: Request API documentation

## Workflow Recommendations

1. **Design First**: Use agent to design API before implementing
2. **Implement Incrementally**: Build features step by step
3. **Test Continuously**: Write tests as you build
4. **Review Regularly**: Have agent review code quality
5. **Document**: Request documentation for complex logic
6. **Optimize**: Request performance analysis

## Integration Tips

### With Frontend Agent

```bash
# Backend agent designs API
API_SPEC=$(cursor-agent "design REST API for user management")

# Frontend agent uses API spec
cursor-agent --system-prompt @frontend-developer-agent/system-prompt.md \
  "implement frontend to consume API: $API_SPEC"
```

### With QA Agent

```bash
# Backend agent implements
cursor-agent "implement user service"

# QA agent writes tests
cursor-agent --system-prompt @qa-engineer-agent/system-prompt.md \
  "write comprehensive tests for user service"
```

