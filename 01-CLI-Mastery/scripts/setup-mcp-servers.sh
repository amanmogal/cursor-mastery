#!/bin/bash

# MCP Server Setup Script
# Configures common MCP servers for Cursor AI

set -e

CURSOR_CONFIG_DIR="$HOME/.cursor"
MCP_CONFIG_FILE="$CURSOR_CONFIG_DIR/mcp.json"

echo "Setting up MCP servers for Cursor AI..."

# Create config directory if it doesn't exist
mkdir -p "$CURSOR_CONFIG_DIR"

# Backup existing config if it exists
if [ -f "$MCP_CONFIG_FILE" ]; then
  echo "Backing up existing MCP configuration..."
  cp "$MCP_CONFIG_FILE" "$MCP_CONFIG_FILE.backup.$(date +%Y%m%d-%H%M%S)"
fi

# Initialize MCP config
cat > "$MCP_CONFIG_FILE" << 'EOF'
{
  "mcpServers": {}
}
EOF

echo ""
echo "MCP Server Setup"
echo "================"
echo ""

# GitHub MCP Server
read -p "Set up GitHub MCP server? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
  read -p "Enter GitHub Personal Access Token: " GITHUB_TOKEN
  if [ -n "$GITHUB_TOKEN" ]; then
    # Update config with GitHub server
    node -e "
      const fs = require('fs');
      const config = JSON.parse(fs.readFileSync('$MCP_CONFIG_FILE', 'utf8'));
      config.mcpServers.github = {
        command: 'npx',
        args: ['-y', '@modelcontextprotocol/server-github'],
        env: {
          GITHUB_PERSONAL_ACCESS_TOKEN: '$GITHUB_TOKEN'
        }
      };
      fs.writeFileSync('$MCP_CONFIG_FILE', JSON.stringify(config, null, 2));
    "
    echo "GitHub MCP server configured"
  fi
fi

# Slack MCP Server
read -p "Set up Slack MCP server? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
  read -p "Enter Slack Bot Token: " SLACK_TOKEN
  if [ -n "$SLACK_TOKEN" ]; then
    node -e "
      const fs = require('fs');
      const config = JSON.parse(fs.readFileSync('$MCP_CONFIG_FILE', 'utf8'));
      config.mcpServers.slack = {
        command: 'npx',
        args: ['-y', '@modelcontextprotocol/server-slack'],
        env: {
          SLACK_BOT_TOKEN: '$SLACK_TOKEN'
        }
      };
      fs.writeFileSync('$MCP_CONFIG_FILE', JSON.stringify(config, null, 2));
    "
    echo "Slack MCP server configured"
  fi
fi

# Notion MCP Server
read -p "Set up Notion MCP server? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
  read -p "Enter Notion API Key: " NOTION_KEY
  if [ -n "$NOTION_KEY" ]; then
    node -e "
      const fs = require('fs');
      const config = JSON.parse(fs.readFileSync('$MCP_CONFIG_FILE', 'utf8'));
      config.mcpServers.notion = {
        command: 'npx',
        args: ['-y', '@modelcontextprotocol/server-notion'],
        env: {
          NOTION_API_KEY: '$NOTION_KEY'
        }
      };
      fs.writeFileSync('$MCP_CONFIG_FILE', JSON.stringify(config, null, 2));
    "
    echo "Notion MCP server configured"
  fi
fi

echo ""
echo "MCP configuration saved to: $MCP_CONFIG_FILE"
echo ""
echo "To verify configuration:"
echo "  cat $MCP_CONFIG_FILE"
echo ""
echo "Note: Restart Cursor for changes to take effect"

