# Advanced Techniques

Master advanced Cursor AI features to maximize productivity and effectiveness.

## YOLO Mode Deep Dive

YOLO (You Only Live Once) mode trusts the agent to execute changes automatically.

### When to Use YOLO Mode

**Safe to Use YOLO:**
- Formatting and linting
- Simple refactoring (extract function, rename variable)
- Adding comments
- Updating documentation
- Running tests
- Simple bug fixes (< 20 lines)

**Avoid YOLO For:**
- Critical production code
- Database migrations
- Security-sensitive changes
- Large refactorings (> 100 lines)
- Complex architectural changes
- Code that affects multiple systems

### Using YOLO Mode

```bash
# Enable YOLO for single command
cursor-agent --yolo "format all Python files"

# Set YOLO as default in config
# ~/.cursor/config.json
{
  "yoloMode": true,
  "yoloWhitelist": ["format", "lint", "test"]
}
```

### YOLO Safety Guidelines

```bash
# Always review critical changes
git diff  # Review before committing

# Use version control
git commit -m "AI formatting"  # Track changes

# Set limits
cursor-agent --yolo --max-changes 50 "refactor code"
```

## Notepads

Store reusable prompts, configurations, and templates.

### Creating Notepads

```bash
# Create a notepad for common tasks
cursor-agent --notepad "common-refactors" "Refactoring patterns: extract function, rename variable, add type annotations"

# Create a notepad for project context
cursor-agent --notepad "project-context" "Project uses React, TypeScript, Tailwind CSS. Follow existing component patterns."
```

### Using Notepads

```bash
# Reference notepad in commands
cursor-agent "@common-refactors extract this function"

cursor-agent "@project-context create a new component"
```

### Managing Notepads

```bash
# List notepads
cursor-agent --list-notepads

# View notepad content
cursor-agent --show-notepad "project-context"

# Update notepad
cursor-agent --update-notepad "project-context" "Updated project context with new patterns"

# Delete notepad
cursor-agent --delete-notepad "old-context"
```

## Code Indexing

Keep AI context current with code indexing.

### How Code Indexing Works

Cursor indexes your codebase to provide up-to-date context:

```bash
# Index entire codebase
cursor-agent --index-codebase

# Index specific directory
cursor-agent --index-directory src/

# Index with exclusions
cursor-agent --index-codebase --exclude "node_modules,dist,build"
```

### When to Re-index

```bash
# Re-index after major changes
git pull origin main
cursor-agent --index-codebase

# Re-index specific modules
cursor-agent --index-directory src/auth/
```

### Indexing Best Practices

1. **Index Regularly**: Keep index current
2. **Exclude Dependencies**: Don't index node_modules, vendor, etc.
3. **Focus on Source**: Index src/, lib/, app/ directories
4. **Update After Changes**: Re-index after major refactorings

## Planning Mode

Pre-think before coding to avoid mistakes.

### Using Planning Mode

```bash
# Plan before implementing
cursor-agent --plan "refactor authentication module"

# Review plan
cursor-agent --show-plan

# Execute plan
cursor-agent --execute-plan

# Modify plan
cursor-agent --update-plan "add error handling step"
```

### Planning Workflow

```bash
#!/bin/bash

FEATURE="user profile management"

# Step 1: Create plan
cursor-agent --plan "$FEATURE"

# Step 2: Review plan
PLAN=$(cursor-agent --show-plan)
echo "$PLAN"

# Step 3: Refine plan
read -p "Modify plan? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
  cursor-agent --update-plan "add comprehensive testing phase"
fi

# Step 4: Execute
cursor-agent --execute-plan
```

### Plan Structure

Plans typically include:
- Task breakdown
- Implementation steps
- Dependencies
- Estimated effort
- Risk assessment

## Keyboard Shortcuts

Maximize editor efficiency with keyboard shortcuts.

### Inline Editing

- `Cmd/Ctrl + K`: Open inline editor
- `Esc`: Close inline editor
- `Enter`: Accept suggestion
- `Tab`: Accept and move to next

### Composer Mode

- `Cmd/Ctrl + I`: Open Composer
- `Cmd/Ctrl + Enter`: Execute Composer task
- `Esc`: Close Composer

### Terminal AI

- `Cmd/Ctrl + K` in terminal: Open terminal AI
- `Cmd/Ctrl + L`: Clear terminal
- `Cmd/Ctrl + R`: Repeat last command

### Code Navigation

- `Cmd/Ctrl + Click`: Go to definition
- `Cmd/Ctrl + P`: Quick file open
- `Cmd/Ctrl + Shift + F`: Search in files
- `Cmd/Ctrl + T`: Go to symbol

## Advanced Context Management

### Context Caching

```bash
# Cache context for reuse
CONTEXT=$(cursor-agent "analyze project structure")
echo "$CONTEXT" > .cached-context.txt

# Reuse cached context
cursor-agent "@.cached-context.txt implement new feature"
```

### Context Compression

```bash
# Compress large context
LARGE_CONTEXT=$(cat large-file.txt)
SUMMARY=$(cursor-agent "summarize in 100 words: $LARGE_CONTEXT")
cursor-agent "based on summary: $SUMMARY, implement feature"
```

### Dynamic Context

```bash
# Build context incrementally
STEP1=$(cursor-agent "analyze requirements")
STEP2=$(cursor-agent "based on: $STEP1, design solution")
STEP3=$(cursor-agent "based on: $STEP2, implement code")
```

## Multi-File Editing

Edit multiple files in a single operation.

### Composer for Multi-File Tasks

```bash
# Edit multiple related files
cursor-agent --composer "refactor authentication: update user-service.ts, auth-service.ts, and token-service.ts to use new authentication pattern"
```

### Coordinated Changes

```bash
# Make coordinated changes across files
cursor-agent "update API contract: modify backend API route, update frontend API client, update API documentation"
```

## Advanced Workflows

### Batch Processing

```bash
# Process multiple files
for file in src/**/*.ts; do
  cursor-agent "add JSDoc comments to $file"
done
```

### Conditional Execution

```bash
# Conditionally run agent
if [ -f "src/new-feature.ts" ]; then
  cursor-agent "review new-feature.ts for quality"
fi
```

### Error Recovery

```bash
# Automatic error recovery
cursor-agent "implement feature" || cursor-agent "previous attempt failed. Try alternative approach."
```

## Performance Optimization

### Reducing Token Usage

```bash
# Use focused context
cursor-agent "@specific-file.ts make change"  # Better than @src/

# Compress context
SUMMARY=$(cursor-agent "summarize context")
cursor-agent "@SUMMARY implement feature"

# Use planning mode
cursor-agent --plan "large task"  # Plan first, then implement
```

### Faster Responses

```bash
# Use appropriate model
cursor-agent --model gpt-3.5-turbo "simple task"  # Faster, cheaper

# Cache common operations
cursor-agent --cache "common refactoring patterns"
```

## Best Practices

1. **Use YOLO Wisely**: Only for safe, low-risk changes
2. **Maintain Notepads**: Keep reusable content organized
3. **Index Regularly**: Keep codebase index current
4. **Plan Complex Tasks**: Think before implementing
5. **Learn Shortcuts**: Speed up common operations
6. **Manage Context**: Keep context focused and relevant
7. **Optimize Performance**: Reduce tokens, use caching

## Next Steps

- Practice learning methodology: [Learning Methodology](01-Learning-Methodology.md)
- Master codebase understanding: [Understanding Codebases](05-Understanding-Codebases.md)

