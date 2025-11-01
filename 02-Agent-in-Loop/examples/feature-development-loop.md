# Feature Development Loop Example

This example demonstrates a complete feature development cycle using multi-agent orchestration.

## Scenario

Develop a user profile management feature with frontend UI, backend API, and comprehensive testing.

## Workflow

### Phase 1: Architecture and Planning

```bash
# Architecture agent designs the feature
ARCH_DOC=$(cursor-agent --model claude-3.5-sonnet "design user profile management feature including: API endpoints, database schema, frontend components, and data flow")

# Save architecture document
echo "$ARCH_DOC" > docs/feature-profile-management.md
```

**Architecture includes:**
- REST API endpoints: GET/PUT /api/users/:id/profile
- Database schema: users table with profile fields
- Frontend components: ProfileView, ProfileEdit
- Data validation rules
- Security considerations

### Phase 2: Backend Implementation

```bash
# Backend agent implements API
cursor-agent --model claude-3.5-sonnet "implement backend API for user profile management based on docs/feature-profile-management.md. Include: database migration, API routes, validation, error handling."

# Validate backend implementation
npm run test:backend
```

**Backend deliverables:**
- Database migration file
- API route handlers
- Validation middleware
- Error handling
- Unit tests

### Phase 3: Frontend Implementation

```bash
# Frontend agent implements UI
cursor-agent --model gpt-4 "implement frontend components for user profile management based on docs/feature-profile-management.md. Include: ProfileView component, ProfileEdit component, form validation, API integration."

# Validate frontend implementation
npm run test:frontend
npm run lint:frontend
```

**Frontend deliverables:**
- ProfileView component
- ProfileEdit component
- Form validation
- API client integration
- Component tests

### Phase 4: Integration and Testing

```bash
# QA agent writes integration tests
cursor-agent --model gpt-4 "write comprehensive integration tests for user profile management feature. Test: API endpoints, frontend components, end-to-end flows, error cases, edge cases."

# Run full test suite
npm test

# Run E2E tests
npm run test:e2e
```

**QA deliverables:**
- Integration tests
- E2E tests
- Test coverage report
- Bug reports (if any)

### Phase 5: Documentation and Deployment

```bash
# Generate documentation
cursor-agent "generate API documentation for user profile endpoints"

cursor-agent "generate component documentation for ProfileView and ProfileEdit components"

# Prepare deployment
cursor-agent --model claude-3.5-sonnet "create deployment checklist for user profile management feature"
```

## Complete Loop Script

```bash
#!/bin/bash

set -e

FEATURE="user-profile-management"
STATE_FILE=".feature-state.json"

# Initialize state
cat > "$STATE_FILE" << EOF
{
  "feature": "$FEATURE",
  "phase": "architecture",
  "completedPhases": [],
  "started": "$(date -Iseconds)"
}
EOF

# Phase 1: Architecture
echo "Phase 1: Architecture and Planning"
ARCH_DOC=$(cursor-agent --model claude-3.5-sonnet "design $FEATURE")
echo "$ARCH_DOC" > "docs/$FEATURE.md"

# Update state
cat > "$STATE_FILE" << EOF
{
  "feature": "$FEATURE",
  "phase": "backend",
  "completedPhases": ["architecture"],
  "architectureDoc": "docs/$FEATURE.md"
}
EOF

# Phase 2: Backend
echo "Phase 2: Backend Implementation"
cursor-agent --model claude-3.5-sonnet "implement backend for $FEATURE based on docs/$FEATURE.md"

# Validate backend
if ! npm run test:backend; then
  echo "Backend tests failed. Fixing..."
  cursor-agent "fix backend implementation and tests"
fi

# Update state
cat > "$STATE_FILE" << EOF
{
  "feature": "$FEATURE",
  "phase": "frontend",
  "completedPhases": ["architecture", "backend"],
  "architectureDoc": "docs/$FEATURE.md"
}
EOF

# Phase 3: Frontend
echo "Phase 3: Frontend Implementation"
cursor-agent --model gpt-4 "implement frontend for $FEATURE based on docs/$FEATURE.md"

# Validate frontend
if ! npm run test:frontend; then
  echo "Frontend tests failed. Fixing..."
  cursor-agent "fix frontend implementation and tests"
fi

# Update state
cat > "$STATE_FILE" << EOF
{
  "feature": "$FEATURE",
  "phase": "testing",
  "completedPhases": ["architecture", "backend", "frontend"],
  "architectureDoc": "docs/$FEATURE.md"
}
EOF

# Phase 4: Testing
echo "Phase 4: Integration and Testing"
cursor-agent --model gpt-4 "write integration and E2E tests for $FEATURE"

# Run all tests
npm test

# Update state
cat > "$STATE_FILE" << EOF
{
  "feature": "$FEATURE",
  "phase": "documentation",
  "completedPhases": ["architecture", "backend", "frontend", "testing"],
  "architectureDoc": "docs/$FEATURE.md"
}
EOF

# Phase 5: Documentation
echo "Phase 5: Documentation"
cursor-agent "generate comprehensive documentation for $FEATURE"

# Final validation
echo "Feature development complete!"
echo "Review: docs/$FEATURE.md"
echo "Tests: npm test"
```

## Handoff Points

### Architecture → Backend

```markdown
# Handoff: Architecture → Backend

## Architecture Decisions
- REST API endpoints defined
- Database schema specified
- Validation rules documented

## Implementation Requirements
- Implement API routes as specified
- Follow database schema
- Include validation middleware
- Add comprehensive error handling

## Context Files
- docs/feature-profile-management.md
- src/database/schema.prisma
```

### Backend → Frontend

```markdown
# Handoff: Backend → Frontend

## API Endpoints Available
- GET /api/users/:id/profile
- PUT /api/users/:id/profile

## API Contracts
- Request/response formats documented
- Error codes defined
- Authentication required

## Context Files
- src/routes/users.ts
- docs/api/users.md
```

### Frontend → QA

```markdown
# Handoff: Frontend → QA

## Components Implemented
- ProfileView component
- ProfileEdit component

## Test Requirements
- Component unit tests
- Integration tests with API
- E2E user flows
- Error handling tests

## Context Files
- src/components/ProfileView.tsx
- src/components/ProfileEdit.tsx
```

## State Management

The feature development loop maintains state across phases:

```json
{
  "feature": "user-profile-management",
  "phase": "frontend",
  "completedPhases": ["architecture", "backend"],
  "architectureDoc": "docs/feature-profile-management.md",
  "backendComplete": true,
  "frontendInProgress": true,
  "started": "2024-01-15T10:00:00Z",
  "lastUpdate": "2024-01-15T11:30:00Z"
}
```

## Key Features

1. **Multi-Agent Collaboration**: Different agents handle different phases
2. **Clear Handoffs**: Explicit context passing between phases
3. **Validation Gates**: Tests must pass before proceeding
4. **State Tracking**: Progress tracked across phases
5. **Documentation**: Architecture and implementation documented

## Benefits

- **Specialization**: Each agent focuses on their expertise
- **Quality**: Validation at each phase
- **Traceability**: Full documentation of decisions
- **Resumable**: Can pause and resume at any phase

