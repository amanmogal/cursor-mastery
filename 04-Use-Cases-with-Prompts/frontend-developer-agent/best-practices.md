# Frontend Developer Agent - Best Practices

Tips for effectively using the Frontend Developer Agent.

## Model Selection

**Recommended: GPT-4**
- Strong coding capabilities
- Good for component implementation
- Fast response times
- Excellent for React/Vue components

**Alternative: Claude 3.5 Sonnet**
- Better for complex state management
- Good for architectural decisions
- Useful for accessibility planning

## Prompt Structure

### Effective Prompts

```
✅ Good: "Create a ProfileEdit component with form validation, 
API integration, loading states, and accessibility features."

❌ Bad: "make profile form"
```

### Include Requirements

```
✅ Good: "Create a responsive card component with: hover effects, 
dark mode support, and mobile-first design."

❌ Bad: "create card"
```

## Common Patterns

### Component Pattern

```
Always request:
1. TypeScript types/interfaces
2. Accessibility attributes
3. Error handling
4. Loading states
5. Responsive design
6. Component tests
```

### Form Pattern

```
Always request:
1. Form validation
2. Error messages
3. Submit handler
4. Loading state
5. Accessible labels
6. Keyboard navigation
```

### API Integration Pattern

```
Always request:
1. Loading states
2. Error handling
3. Retry logic (if needed)
4. Caching strategy
5. Optimistic updates (if applicable)
```

## Iterative Development

### Start Simple, Then Enhance

```bash
# Step 1: Basic component
cursor-agent "create ProfileView component"

# Step 2: Add styling
cursor-agent "add styling to ProfileView: modern card design, responsive layout"

# Step 3: Add API integration
cursor-agent "integrate ProfileView with GET /api/users/:id endpoint"

# Step 4: Add error handling
cursor-agent "add error handling and loading states to ProfileView"
```

## Code Review with Agent

### Review Before Committing

```bash
# Have agent review component
cursor-agent "review this component for: accessibility issues, 
performance problems, and best practices"
```

## Testing Strategy

### Write Tests Alongside Code

```bash
# Implement and test together
cursor-agent "create ProfileEdit component and write tests for form validation and submission"
```

### Test Accessibility

```bash
# Request accessibility tests
cursor-agent "write tests to verify ProfileEdit component is accessible: 
keyboard navigation, screen reader support, ARIA attributes"
```

## Performance Considerations

### Request Performance Optimization

```bash
cursor-agent "optimize this component for performance: memoization, 
code splitting, lazy loading"
```

### Analyze Bundle Size

```bash
cursor-agent "analyze this component's impact on bundle size and 
suggest optimizations"
```

## Accessibility

### Always Mention Accessibility

```
✅ Good: "Create accessible navigation menu with keyboard support"

❌ Bad: "create navigation menu"
```

### Request Accessibility Review

```bash
cursor-agent "review this component for WCAG compliance and 
accessibility issues"
```

## Common Mistakes to Avoid

1. **Ignoring Accessibility**: Always request accessibility features
2. **No Error Handling**: Always request error and loading states
3. **Not Responsive**: Always specify responsive requirements
4. **Missing Types**: Request TypeScript types for type safety
5. **No Tests**: Request component tests
6. **Poor Performance**: Consider performance implications

## Workflow Recommendations

1. **Design First**: Use agent to plan component structure
2. **Implement Incrementally**: Build features step by step
3. **Test Continuously**: Write tests as you build
4. **Review Regularly**: Have agent review code quality
5. **Optimize**: Request performance analysis
6. **Accessibility Check**: Always verify accessibility

## Integration Tips

### With Backend Agent

```bash
# Backend agent designs API
API_SPEC=$(cursor-agent --system-prompt @backend-developer-agent/system-prompt.md "design user API")

# Frontend agent consumes API
cursor-agent --system-prompt @frontend-developer-agent/system-prompt.md \
  "implement frontend to consume API: $API_SPEC"
```

### With QA Agent

```bash
# Frontend agent implements
cursor-agent "create ProfileEdit component"

# QA agent writes tests
cursor-agent --system-prompt @qa-engineer-agent/system-prompt.md \
  "write comprehensive tests for ProfileEdit component"
```

