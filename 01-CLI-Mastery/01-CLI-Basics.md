# CLI Basics

Learn the fundamentals of using Cursor AI from the command line.

> **Reference**: For official Cursor installation and CLI documentation, see [Cursor Documentation](https://cursor.com/docs/).

## Installation

Cursor is primarily a desktop application with built-in AI features. Installation methods vary by platform:

### macOS

1. Download from [cursor.com](https://cursor.com)
2. Or use Homebrew: `brew install --cask cursor`

### Linux

1. Download the appropriate package from [cursor.com](https://cursor.com)
2. Install using your package manager

### Windows

1. Download the installer from [cursor.com](https://cursor.com)
2. Run the installer

For detailed installation instructions, see the [official Cursor documentation](https://cursor.com/docs/).

## Cursor Editor Features

Cursor provides AI-powered features within the editor:

### Composer Mode

Use Composer (Cmd+I / Ctrl+I) for multi-file edits and complex tasks. Reference: [Cursor Composer Documentation](https://cursor.com/docs/composer)

### Chat Mode

Use Chat (Cmd+L / Ctrl+L) for asking questions and getting help. Reference: [Cursor Chat Documentation](https://cursor.com/docs/chat)

### Keyboard Shortcuts

- `Cmd/Ctrl + K` - Inline edit (select code, press shortcut, describe change)
- `Cmd/Ctrl + L` - Open Chat
- `Cmd/Ctrl + I` - Open Composer

For complete keyboard shortcuts, see [Cursor Documentation](https://cursor.com/docs/).

## Configuration

### .cursorrules File

Create a `.cursorrules` file in your project root to customize AI behavior:

```
# Example .cursorrules
- Use TypeScript for all new code
- Follow ESLint configuration
- Write tests for all functions
```

Reference: [Cursor Rules Documentation](https://cursor.com/docs/rules)

### Model Selection

In Cursor settings, you can select which AI model to use:
- Claude 3.5 Sonnet
- GPT-4
- Other available models

Model availability depends on your Cursor subscription. See [Cursor Documentation](https://cursor.com/docs/) for model options.

## Common Workflows

### Code Generation

1. Open Chat (Cmd/Ctrl + L)
2. Describe what you want to build
3. Accept or modify the generated code

### Code Refactoring

1. Select code to refactor
2. Press Cmd/Ctrl + K for inline edit
3. Describe the refactoring
4. Review and accept changes

### Multi-File Changes

1. Open Composer (Cmd/Ctrl + I)
2. Describe the changes needed across files
3. Review the proposed changes
4. Accept or modify

## Troubleshooting

For troubleshooting, see:
- [Cursor Documentation](https://cursor.com/docs/)
- [Cursor Troubleshooting Guide](08-Troubleshooting/)

## Next Steps

- Learn productivity shortcuts: [CLI Productivity Hacks](02-CLI-Productivity-Hacks.md)
- Set up MCP integration: [MCP Integration](03-MCP-Integration.md)
- Automate workflows: [CLI Advanced Workflows](04-CLI-Advanced-Workflows.md)

