# CLI Productivity Hacks

Boost your productivity with these powerful Cursor AI CLI shortcuts and techniques.

## Inline Editing with Cmd/Ctrl + K

Use `Cmd+K` (macOS) or `Ctrl+K` (Windows/Linux) in your terminal for instant inline editing:

1. Type your command
2. Press `Cmd/Ctrl + K` to open Cursor AI
3. Describe the change you want
4. Review and accept the edit

### Example

```bash
# Before: git commit -m "fix bug"
# Press Cmd+K, type "add --no-verify flag"
# After: git commit --no-verify -m "fix bug"
```

## YOLO Mode

YOLO (You Only Live Once) mode trusts the agent to execute changes automatically without review.

### When to Use YOLO Mode

- Simple, low-risk tasks
- Formatting and linting
- Repetitive refactoring
- Well-tested workflows

### When to Avoid YOLO Mode

- Critical production code
- Complex architectural changes
- Database migrations
- Security-sensitive operations

### Enabling YOLO Mode

```bash
# For a single command
cursor-agent --yolo "format all Python files"

# Set as default in config
# ~/.cursor/config.json
{
  "yoloMode": true
}
```

## Context Shortcuts with @ Mentions

Use `@` to quickly inject context into your prompts:

```bash
# Reference a file
cursor-agent "@src/utils/helpers.ts refactor this function"

# Reference multiple files
cursor-agent "@package.json @tsconfig.json update configuration"

# Reference a directory
cursor-agent "@tests/ write tests for this module"
```

### Available @ References

- `@filename` - Include file content
- `@dirname/` - Include directory contents
- `@.cursorrules` - Include project rules
- `@README.md` - Include README context

## Keyboard Shortcuts

### Terminal AI Shortcuts

- `Cmd/Ctrl + K` - Open inline editor
- `Cmd/Ctrl + L` - Clear terminal and start new session
- `Cmd/Ctrl + R` - Repeat last agent command
- `Esc` - Cancel current agent operation

### Agent Interaction Shortcuts

- `y` - Yes/Approve
- `n` - No/Reject
- `s` - Skip current change
- `a` - Approve all remaining changes
- `q` - Quit agent session

## Local History

Cursor maintains a local history of AI-generated changes, allowing you to undo AI modifications.

### Viewing History

```bash
# View recent changes
cursor-agent --history

# View changes for specific file
cursor-agent --history src/main.ts

# View changes for time range
cursor-agent --history --since "1 hour ago"
```

### Undoing Changes

```bash
# Undo last change
cursor-agent --undo

# Undo specific change by ID
cursor-agent --undo <change-id>

# Undo all changes from session
cursor-agent --undo --session <session-id>
```

### Example Workflow

```bash
# Make changes
cursor-agent "refactor authentication logic"

# Review changes
git diff

# Undo if needed
cursor-agent --undo

# Or commit if good
git add . && git commit -m "refactor authentication"
```

## Composer for Multi-File Tasks

Use Composer mode for tasks that span multiple files:

```bash
# Enable composer mode
cursor-agent --composer "refactor user authentication across all files"

# Composer will:
# 1. Identify all related files
# 2. Make coordinated changes
# 3. Ensure consistency across files
```

### When to Use Composer

- Refactoring across multiple modules
- Updating API contracts
- Migrating frameworks
- Adding features that touch many files

## Context Management

### Efficient Context Usage

Limit context to what's necessary:

```bash
# Too broad (slow, expensive)
cursor-agent "@. refactor everything"

# Better (focused, fast)
cursor-agent "@src/auth/ refactor authentication module"
```

### Context Caching

Cursor caches context for faster subsequent requests:

```bash
# First request (slower, builds cache)
cursor-agent "@src/ analyze code structure"

# Subsequent requests (faster, uses cache)
cursor-agent "@src/ suggest improvements"
```

## Quick Command Templates

### Code Review

```bash
cursor-agent "@src/ review code quality and suggest improvements"
```

### Bug Fixing

```bash
cursor-agent "@tests/failing-test.ts fix this failing test"
```

### Documentation

```bash
cursor-agent "@src/utils.ts generate JSDoc documentation"
```

### Testing

```bash
cursor-agent "@src/component.tsx write unit tests"
```

## Tips for Maximum Productivity

1. **Use keyboard shortcuts** - Memorize `Cmd/Ctrl + K` for instant editing
2. **Leverage @ mentions** - Quickly add context without typing full paths
3. **Enable YOLO for safe tasks** - Save time on formatting and simple refactoring
4. **Review history before committing** - Use `--history` to audit changes
5. **Use Composer for multi-file changes** - Maintain consistency automatically
6. **Cache context strategically** - Group related tasks to reuse context

## Advanced Techniques

### Chaining Commands

```bash
# Run multiple commands in sequence
cursor-agent "format code" && cursor-agent "run tests" && cursor-agent "update docs"
```

### Conditional Execution

```bash
# Only run if tests pass
npm test && cursor-agent "refactor based on test results"
```

### Background Processing

```bash
# Start long-running task in background
cursor-agent --background "analyze entire codebase"

# Continue working while agent runs
# Check status later
cursor-agent --status
```

## Next Steps

- Integrate MCP servers: [MCP Integration](03-MCP-Integration.md)
- Automate workflows: [CLI Advanced Workflows](04-CLI-Advanced-Workflows.md)

