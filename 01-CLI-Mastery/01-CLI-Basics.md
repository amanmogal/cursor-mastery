# CLI Basics

Learn the fundamentals of using Cursor AI from the command line.

## Installation

### macOS

```bash
# Using Homebrew
brew install cursor

# Or download from Cursor website
```

### Linux

```bash
# Download .deb or .rpm package from Cursor website
# Install using your package manager

# For Debian/Ubuntu
sudo dpkg -i cursor_*.deb

# For RedHat/CentOS
sudo rpm -i cursor_*.rpm
```

### Windows

1. Download the installer from the Cursor website
2. Run the installer
3. Add Cursor to your PATH during installation

## Verification

After installation, verify Cursor CLI is available:

```bash
cursor --version
cursor-agent --help
```

## Core Commands

### cursor-agent

The main CLI tool for running agents:

```bash
# Basic usage
cursor-agent "your task description"

# With model specification
cursor-agent --model claude-3.5-sonnet "your task"

# Non-interactive mode
cursor-agent --non-interactive "your task"
```

### Model Switching

Switch between available models:

```bash
# List available models
cursor-agent --list-models

# Use specific model
cursor-agent --model gpt-4 "your task"
cursor-agent --model claude-3.5-sonnet "your task"
cursor-agent --model gemini-pro "your task"
```

### Agent Modes

#### Interactive Mode (Default)

Interactive mode allows you to review and approve agent actions:

```bash
cursor-agent "refactor this code"
# Agent will ask for confirmation before making changes
```

#### Non-Interactive Mode

Non-interactive mode trusts the agent to execute changes automatically:

```bash
cursor-agent --non-interactive "format all Python files"
# Agent executes changes without prompts
```

#### Background Agents

Run agents in the background:

```bash
# Start background agent
cursor-agent --background "long-running task"

# Check agent status
cursor-agent --status

# Stop background agent
cursor-agent --stop <agent-id>
```

## Configuration

### Global Configuration

Cursor CLI configuration is stored in `~/.cursor/config.json`:

```json
{
  "defaultModel": "claude-3.5-sonnet",
  "interactive": true,
  "maxTokens": 4000
}
```

### Project-Specific Configuration

Create `.cursor/config.json` in your project root:

```json
{
  "model": "gpt-4",
  "interactive": false,
  "rules": ".cursorrules"
}
```

## Common Tasks

### Code Generation

```bash
cursor-agent "create a REST API endpoint for user authentication"
```

### Code Refactoring

```bash
cursor-agent "refactor this function to use async/await"
```

### Testing

```bash
cursor-agent "write unit tests for the UserService class"
```

### Documentation

```bash
cursor-agent "generate API documentation for this module"
```

## Troubleshooting

### Command Not Found

If `cursor-agent` is not found:

1. Verify installation: `cursor --version`
2. Check PATH: `echo $PATH`
3. Restart your terminal
4. Reinstall if necessary

### Permission Issues

On Linux/macOS, ensure scripts are executable:

```bash
chmod +x /path/to/cursor-agent
```

### Model Not Available

If a model is not available:

1. Check your Cursor subscription
2. Verify model name spelling
3. Try a different model

## Next Steps

- Learn productivity shortcuts: [CLI Productivity Hacks](02-CLI-Productivity-Hacks.md)
- Set up MCP integration: [MCP Integration](03-MCP-Integration.md)
- Automate workflows: [CLI Advanced Workflows](04-CLI-Advanced-Workflows.md)

