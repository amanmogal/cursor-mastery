# Documentation Standards

## Reference Policy

All documentation in this repository must reference official Cursor documentation and features.

## Official Documentation

**Primary Reference**: [Cursor Documentation](https://cursor.com/docs/)

All features, commands, and capabilities must be based on actual Cursor functionality as documented at https://cursor.com/docs/

## Cursor Editor Features (Real)

### Keyboard Shortcuts
- `Cmd/Ctrl + K` - Inline edit (select code, describe change)
- `Cmd/Ctrl + L` - Open Chat
- `Cmd/Ctrl + I` - Open Composer

### Editor Features
- **Chat** - Ask questions, get help with code
- **Composer** - Multi-file edits and complex tasks
- **Inline Edit** - Quick edits to selected code
- **@ Mentions** - Reference files, functions, symbols in Chat/Composer
- **.cursorrules** - Project-specific AI behavior configuration

### MCP (Model Context Protocol)
- Real feature for integrating external tools
- Reference: [Cursor MCP Documentation](https://cursor.com/docs/)

## What NOT to Document

- Fictional CLI commands like `cursor-agent`
- Non-existent flags like `--yolo`, `--notepad`, `--background`
- Commands that don't exist in actual Cursor

## Example Corrections

**Wrong:**
```bash
cursor-agent --yolo "format code"
cursor-agent --notepad "context" "save"
```

**Right:**
```markdown
1. Select the code to format
2. Press `Cmd/Ctrl + K` for inline edit
3. Type "format this code"
4. Accept the changes
```

## Adding References

Always include references to official docs:
```markdown
> **Reference**: See [Cursor Documentation](https://cursor.com/docs/) for official feature documentation.
```

