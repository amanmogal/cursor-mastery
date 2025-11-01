# Models, Rules, and Context

Reference guide for model selection, rules configuration, and context planning.

## Overview

This section provides comprehensive guidance on choosing the right AI models, structuring `.cursorrules` files, and planning context effectively for optimal Cursor AI performance.

## Contents

1. **Model Selection Guide** - Which model for what (Claude, GPT, Gemini) - *Coming soon*
2. **Rules Best Practices** - `.cursorrules` structure and organization - *Coming soon*
3. **[Rule Sets Library](03-Rule-Sets-Library/)** - Pre-built rulesets by language/framework
4. **Context Planning** - How to structure context effectively - *Coming soon*
5. **Planning Mode Guide** - Using planning mode for complex tasks - *Coming soon*

## Quick Reference

### Model Selection
- **Claude 3.5 Sonnet**: Best for reasoning, complex tasks, architecture
- **GPT-4**: Strong coding, multimodal capabilities, frontend work
- **Gemini**: Good for certain domains, integration support

### Rules Organization
- Keep rules focused and specific
- Organize by category (code style, testing, security)
- Use clear, descriptive rule names
- Document rule purposes

### Context Planning
- Include only necessary files
- Use MDC files for structured context
- Plan context before complex tasks
- Refresh context for long-running tasks

## Examples

See the [examples](examples/) directory for:
- Monorepo rules configuration
- Security-focused rules
- Performance-focused rules

## Rule Sets

Pre-built rule sets available in [03-Rule-Sets-Library](03-Rule-Sets-Library/):
- JavaScript/TypeScript
- Python
- Rust
- React/Next.js

