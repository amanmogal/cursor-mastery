# Use Cases with Prompts

Pre-built agent configurations for common development roles. Each agent includes system prompts, example user prompts, usage examples, and best practices.

> **Reference**: All features documented here are based on the official [Cursor Documentation](https://cursor.com/docs/).

> **Note**: The examples show how to structure prompts for different roles. Use these prompts in Cursor's Chat (Cmd/Ctrl + L) or Composer (Cmd/Ctrl + I). See [CURSOR-USAGE-NOTE.md](../../CURSOR-USAGE-NOTE.md) for details.

## Available Agents

- **[Backend Developer Agent](backend-developer-agent/)** - API design, database, authentication, server-side logic
- **[Frontend Developer Agent](frontend-developer-agent/)** - UI components, state management, styling, user experience
- **[QA Engineer Agent](qa-engineer-agent/)** - Test strategy, test writing, bug detection, quality assurance
- [Marketing Agent](marketing-agent/) - Content creation, campaigns, SEO, analytics
- [UI/UX Designer Agent](ui-ux-designer-agent/) - Design systems, wireframing, accessibility, user research
- [DevOps Engineer Agent](devops-engineer-agent/) - CI/CD, infrastructure, deployment, monitoring
- [Product Manager Agent](product-manager-agent/) - Feature specs, roadmaps, PRDs, metrics

## How to Use

Each agent folder contains:

1. **system-prompt.md** - Role definition and expertise areas (copy to `.cursorrules` or use as Chat context)
2. **user-prompts.md** - Example prompts for this role
3. **cli-command.sh** - Conceptual examples (adapt to Cursor editor usage)
4. **best-practices.md** - Tips specific to this role

### Quick Start

**Option 1: Add to .cursorrules**
1. Copy content from `system-prompt.md` to your project's `.cursorrules` file
2. Use Chat (Cmd/Ctrl + L) or Composer (Cmd/Ctrl + I) with prompts from `user-prompts.md`

**Option 2: Use in Chat/Composer**
1. Open Chat (Cmd/Ctrl + L) or Composer (Cmd/Ctrl + I)
2. Reference the system prompt: `@system-prompt.md` (or copy relevant parts)
3. Use prompts from `user-prompts.md`

**Example workflows:**
- Backend: Open Composer, use backend prompts to "implement REST API for users"
- Frontend: Open Chat, use frontend prompts to "create user profile component"  
- QA: Open Composer, use QA prompts to "write tests for user service"

## Choosing the Right Agent

- **Backend**: API endpoints, database queries, server logic, authentication
- **Frontend**: React components, UI/UX, state management, styling
- **QA**: Test writing, bug finding, quality assurance, test strategy
- **Marketing**: Content, campaigns, SEO, social media
- **UI/UX**: Design systems, wireframes, accessibility, user research
- **DevOps**: CI/CD, Docker, Kubernetes, deployment
- **Product**: Feature specs, roadmaps, requirements, metrics

## Contributing

Want to add a new agent role? See [CONTRIBUTING.md](../../CONTRIBUTING.md) for guidelines.

