#!/bin/bash

# QA Engineer Agent - CLI Command Examples

# Basic usage with system prompt
cursor-agent --system-prompt @qa-engineer-agent/system-prompt.md "write tests for UserService"

# With specific model (GPT-4 recommended for QA)
cursor-agent --model gpt-4 --system-prompt @qa-engineer-agent/system-prompt.md "write comprehensive E2E tests for user registration"

# Non-interactive mode for automated tasks
cursor-agent --non-interactive --system-prompt @qa-engineer-agent/system-prompt.md "analyze test coverage and suggest improvements"

# With context files
cursor-agent --system-prompt @qa-engineer-agent/system-prompt.md "@src/services/user-service.ts write unit tests"

# Interactive mode for complex tasks
cursor-agent --interactive --system-prompt @qa-engineer-agent/system-prompt.md "create test strategy for authentication feature"

# Example: Complete test suite
cursor-agent --model gpt-4 --system-prompt @qa-engineer-agent/system-prompt.md "
Write comprehensive test suite for user profile management:
- Unit tests for business logic
- Integration tests for API endpoints
- E2E tests for user flows
- Security tests for vulnerabilities
- Performance tests for load handling
- Edge case coverage
"

