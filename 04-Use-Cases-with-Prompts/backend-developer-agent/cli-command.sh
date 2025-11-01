#!/bin/bash

# Backend Developer Agent - Usage Examples
#
# NOTE: Cursor is an editor application, not a CLI tool.
# These examples show how to structure prompts. Use them in:
# - Cursor Chat (Cmd/Ctrl + L)
# - Cursor Composer (Cmd/Ctrl + I)
#
# Reference: https://cursor.com/docs/
# See also: ../../CURSOR-USAGE-NOTE.md

# Example 1: Basic usage
# 1. Copy content from system-prompt.md to .cursorrules OR
# 2. Open Chat (Cmd/Ctrl + L), type: @system-prompt.md
# 3. Then use prompt: "implement REST API for users"

# Example 2: With specific context
# 1. Open Composer (Cmd/Ctrl + I)
# 2. Reference system prompt: @backend-developer-agent/system-prompt.md
# 3. Use prompt: "design database schema for e-commerce platform"
# 4. Select model in Cursor settings if needed (Claude 3.5 Sonnet recommended for backend)

# Example 3: Testing workflow
# 1. Open Chat or Composer
# 2. Reference system prompt
# 3. Prompt: "write tests for API endpoints"

# Example 4: With file context
# 1. Open Composer (Cmd/Ctrl + I)
# 2. Type: @api-spec.md @system-prompt.md
# 3. Prompt: "implement API endpoints based on the spec"

# Example 5: Complex refactoring
# 1. Open Composer (Cmd/Ctrl + I) for multi-file changes
# 2. Reference system prompt
# 3. Prompt: "refactor authentication module"

# Example 6: Complete feature
# 1. Open Composer (Cmd/Ctrl + I)
# 2. Reference system prompt
# 3. Use this prompt:
# "Create a complete REST API for task management:
# - Database schema with migrations
# - CRUD endpoints with validation
# - JWT authentication
# - Error handling
# - API documentation"

