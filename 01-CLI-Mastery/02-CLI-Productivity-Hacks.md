# CLI Productivity Hacks

Boost your productivity with these powerful Cursor AI editor shortcuts and techniques.

> **Reference**: All features documented here are based on the official [Cursor Documentation](https://cursor.com/docs/).

## Inline Editing with Cmd/Ctrl + K

Use `Cmd+K` (macOS) or `Ctrl+K` (Windows/Linux) for instant inline editing in the Cursor editor:

1. Select the code you want to edit
2. Press `Cmd/Ctrl + K`
3. Describe the change you want
4. Review and accept the edit

Reference: [Cursor Inline Edit Documentation](https://cursor.com/docs/)

### Example

```
Before: const user = getUser(id);
Select the line, press Cmd+K, type "add null check"
After: const user = getUser(id);
if (!user) throw new Error('User not found');
```

## Auto-Accepting Changes

Cursor allows you to review changes before accepting them. For simple, low-risk tasks, you can quickly accept changes.

### When to Auto-Accept

- Simple formatting changes
- Obvious fixes
- Well-understood patterns
- Low-risk modifications

### When to Review Carefully

- Critical production code
- Complex architectural changes
- Database migrations
- Security-sensitive operations

### Using Auto-Accept

In Cursor, after an inline edit or Composer change:
1. Review the diff
2. If confident, accept immediately
3. For complex changes, review line-by-line first

Reference: [Cursor Editor Features](https://cursor.com/docs/)

## Context Shortcuts with @ Mentions

Use `@` to quickly inject context into Chat or Composer prompts. This is a real Cursor feature.

### In Chat or Composer

Type `@` and you'll see options to reference:
- Files (`@filename.ts`)
- Functions (`@functionName`)
- Symbols
- Folders

### Example Usage

**In Chat (Cmd/Ctrl + L):**
```
@src/utils/helpers.ts refactor the getUserId function to use async/await
```

**In Composer (Cmd/Ctrl + I):**
```
@package.json @tsconfig.json update configuration to use TypeScript 5.0
```

### Available @ References

- `@filename` - Include file content
- `@functionName` - Reference a specific function
- `@symbol` - Reference code symbols
- `@.cursorrules` - Include project rules

Reference: [Cursor @ Mentions Documentation](https://cursor.com/docs/)

## Keyboard Shortcuts

### Cursor Editor Shortcuts

- `Cmd/Ctrl + K` - Inline edit (select code, describe change)
- `Cmd/Ctrl + L` - Open Chat
- `Cmd/Ctrl + I` - Open Composer
- `Esc` - Close Chat/Composer

For complete keyboard shortcuts, see [Cursor Documentation](https://cursor.com/docs/).

## Undoing Changes

Cursor maintains editor history. You can undo AI-generated changes using standard editor controls:

### Standard Undo

- `Cmd/Ctrl + Z` - Undo last change
- Continue pressing to undo multiple changes

### Using Git

For more control over AI changes:

```bash
# Review changes
git diff

# Undo all changes
git checkout .

# Or selectively undo
git checkout -- path/to/file.ts
```

### Best Practice

Always review AI-generated changes before committing:
1. Use `git diff` to see what changed
2. Review the changes carefully
3. Test if needed
4. Commit when satisfied

## Composer for Multi-File Tasks

Use Composer (Cmd/Ctrl + I) for tasks that span multiple files:

1. Press `Cmd/Ctrl + I` to open Composer
2. Describe the multi-file changes needed
3. Review the proposed changes across files
4. Accept or modify individual changes

Reference: [Cursor Composer Documentation](https://cursor.com/docs/composer)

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

