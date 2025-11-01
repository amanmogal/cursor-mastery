# MCP Integration

Learn how to integrate and use Model Context Protocol (MCP) servers with Cursor AI.

> **Reference**: For official MCP documentation, see [Cursor MCP Documentation](https://cursor.com/docs/).

## What is MCP?

Model Context Protocol (MCP) is a standardized protocol that allows Cursor AI to interact with external tools and services. MCP servers provide additional capabilities like GitHub integration, Slack notifications, Notion sync, and more.

## Understanding MCP

MCP servers act as bridges between Cursor AI and external services:

- **Tools**: Functions the agent can call (e.g., create GitHub PR, send Slack message)
- **Resources**: Data the agent can access (e.g., GitHub repos, Notion pages)
- **Prompts**: Pre-built prompt templates for common tasks

## Pre-built MCP Servers

### GitHub MCP Server

Integrate GitHub operations:

```bash
# Configure in mcp.json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "your-token"
      }
    }
  }
}
```

**Capabilities:**
- Create and manage pull requests
- Read repository information
- Access file contents
- Manage issues

### Slack MCP Server

Send notifications and interact with Slack:

```bash
{
  "mcpServers": {
    "slack": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-slack"],
      "env": {
        "SLACK_BOT_TOKEN": "xoxb-your-token"
      }
    }
  }
}
```

**Capabilities:**
- Send messages to channels
- Read channel history
- Manage reactions
- Create threads

### Notion MCP Server

Sync with Notion workspaces:

```bash
{
  "mcpServers": {
    "notion": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-notion"],
      "env": {
        "NOTION_API_KEY": "your-api-key"
      }
    }
  }
}
```

**Capabilities:**
- Read and write pages
- Query databases
- Create and update blocks
- Search content

### Composio Hub

Access multiple integrations through Composio:

```bash
{
  "mcpServers": {
    "composio": {
      "command": "npx",
      "args": ["-y", "@composio/core"],
      "env": {
        "COMPOSIO_API_KEY": "your-api-key"
      }
    }
  }
}
```

## Configuration

### mcp.json Location

MCP configuration is stored in `~/.cursor/mcp.json` for global settings or `.cursor/mcp.json` in your project root for project-specific settings.

### Basic Configuration Structure

```json
{
  "mcpServers": {
    "server-name": {
      "command": "command-to-run",
      "args": ["arg1", "arg2"],
      "env": {
        "ENV_VAR": "value"
      }
    }
  }
}
```

### Example: Complete mcp.json

```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "ghp_xxxxxxxxxxxx"
      }
    },
    "slack": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-slack"],
      "env": {
        "SLACK_BOT_TOKEN": "xoxb-xxxxxxxxxxxx"
      }
    },
    "notion": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-notion"],
      "env": {
        "NOTION_API_KEY": "secret_xxxxxxxxxxxx"
      }
    }
  }
}
```

## Using MCP Servers

### Automatic Detection

Once configured, Cursor AI automatically detects and uses available MCP servers:

```bash
# Agent can now use GitHub tools
cursor-agent "create a pull request for the current changes"

# Agent can use Slack tools
cursor-agent "notify the team channel about the deployment"

# Agent can use Notion tools
cursor-agent "update the project status page in Notion"
```

### Explicit Server Usage

Reference specific servers in your prompts:

```bash
cursor-agent "using GitHub MCP, create a PR with title 'Feature: Add authentication'"
```

## Building Custom MCP Servers

### Prerequisites

- Node.js 18+ or Python 3.8+
- Understanding of MCP protocol
- TypeScript (for Node.js servers)

### Basic TypeScript MCP Server

```typescript
import { Server } from "@modelcontextprotocol/sdk/server/index.js";
import { StdioServerTransport } from "@modelcontextprotocol/sdk/server/stdio.js";

const server = new Server(
  {
    name: "my-custom-server",
    version: "1.0.0",
  },
  {
    capabilities: {
      tools: {},
    },
  }
);

// Define a tool
server.setRequestHandler("tools/list", async () => ({
  tools: [
    {
      name: "custom_action",
      description: "Performs a custom action",
      inputSchema: {
        type: "object",
        properties: {
          input: {
            type: "string",
            description: "Input for the action",
          },
        },
        required: ["input"],
      },
    },
  ],
}));

// Handle tool calls
server.setRequestHandler("tools/call", async (request) => {
  if (request.params.name === "custom_action") {
    const input = request.params.arguments?.input;
    // Perform your custom action
    return {
      content: [
        {
          type: "text",
          text: `Action completed with input: ${input}`,
        },
      ],
    };
  }
});

// Start server
const transport = new StdioServerTransport();
await server.connect(transport);
```

### Building and Testing

```bash
# Install dependencies
npm install @modelcontextprotocol/sdk

# Build TypeScript
npm run build

# Test with MCP Inspector
npx @modelcontextprotocol/inspector node dist/index.js
```

## Real-World Examples

### GitHub PR Automation

```bash
# Configure GitHub MCP (see above)

# Automate PR creation
cursor-agent "create a PR for current branch with title from commit message"
```

### Slack Notifications

```bash
# Configure Slack MCP (see above)

# Notify on deployment
cursor-agent "send a message to #deployments channel: 'Production deployment completed successfully'"
```

### Notion Documentation Sync

```bash
# Configure Notion MCP (see above)

# Sync code changes to Notion
cursor-agent "update the API documentation page in Notion with latest changes"
```

## Troubleshooting

### Server Not Found

If MCP server is not detected:

1. Verify `mcp.json` configuration
2. Check server command is correct
3. Ensure dependencies are installed
4. Review server logs for errors

### Authentication Issues

If authentication fails:

1. Verify API tokens are correct
2. Check token permissions
3. Ensure tokens haven't expired
4. Review environment variables

### Server Errors

If server crashes:

1. Check server logs
2. Verify Node.js/Python version
3. Test server independently with MCP Inspector
4. Review server code for errors

## Best Practices

1. **Secure API Keys**: Never commit tokens to version control
2. **Use Environment Variables**: Store sensitive data in environment variables
3. **Test Servers Independently**: Use MCP Inspector before integrating
4. **Version Control**: Pin MCP server versions for stability
5. **Error Handling**: Implement proper error handling in custom servers
6. **Documentation**: Document custom server capabilities

## Next Steps

- See setup script: [setup-mcp-servers.sh](scripts/setup-mcp-servers.sh)
- Learn advanced workflows: [CLI Advanced Workflows](04-CLI-Advanced-Workflows.md)
- Build custom servers: See Advanced Topics section

