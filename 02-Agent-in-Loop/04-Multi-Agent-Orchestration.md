# Multi-Agent Orchestration

Coordinate multiple specialized agents to handle complex tasks that require diverse expertise.

## Overview

Multi-agent orchestration involves:
- Assigning roles to specialized agents
- Breaking tasks into agent-sized chunks
- Managing handoffs between agents
- Resolving conflicts when agents disagree

## Role Assignment

Assign agents based on their strengths and the task requirements.

### Common Agent Roles

#### Architecture Agent
- **Model**: Claude 3.5 Sonnet (best reasoning)
- **Responsibilities**: System design, architecture decisions, technical planning
- **Use Cases**: Designing new features, refactoring architecture, technical planning

#### Frontend Agent
- **Model**: GPT-4 (strong coding)
- **Responsibilities**: UI components, styling, frontend logic, user experience
- **Use Cases**: Building React components, implementing designs, frontend features

#### Backend Agent
- **Model**: Claude 3.5 Sonnet (complex logic)
- **Responsibilities**: API design, database queries, business logic, server-side code
- **Use Cases**: REST APIs, database operations, authentication, backend services

#### QA Agent
- **Model**: GPT-4 (thorough testing)
- **Responsibilities**: Test writing, bug finding, quality assurance, edge cases
- **Use Cases**: Unit tests, integration tests, test coverage, bug detection

#### DevOps Agent
- **Model**: Claude 3.5 Sonnet (infrastructure reasoning)
- **Responsibilities**: CI/CD, deployment, infrastructure, monitoring
- **Use Cases**: GitHub Actions, Docker, Kubernetes, deployment pipelines

### Role Assignment Strategy

```bash
#!/bin/bash

# Determine task type
TASK="$1"

if [[ "$TASK" == *"design"* ]] || [[ "$TASK" == *"architecture"* ]]; then
  ROLE="architecture"
  MODEL="claude-3.5-sonnet"
elif [[ "$TASK" == *"frontend"* ]] || [[ "$TASK" == *"UI"* ]] || [[ "$TASK" == *"component"* ]]; then
  ROLE="frontend"
  MODEL="gpt-4"
elif [[ "$TASK" == *"backend"* ]] || [[ "$TASK" == *"API"* ]] || [[ "$TASK" == *"server"* ]]; then
  ROLE="backend"
  MODEL="claude-3.5-sonnet"
elif [[ "$TASK" == *"test"* ]] || [[ "$TASK" == *"QA"* ]]; then
  ROLE="qa"
  MODEL="gpt-4"
else
  ROLE="general"
  MODEL="claude-3.5-sonnet"
fi

echo "Assigned role: $ROLE with model: $MODEL"
cursor-agent --model "$MODEL" "$TASK"
```

## Task Breakdown

Split complex features into agent-sized chunks.

### Breaking Down Features

```bash
#!/bin/bash

FEATURE="user authentication system"

# Step 1: Architecture agent designs solution
ARCH_DOC=$(cursor-agent --model claude-3.5-sonnet "design architecture for: $FEATURE")

# Step 2: Backend agent implements API
BACKEND_RESULT=$(cursor-agent --model claude-3.5-sonnet "implement backend API based on: $ARCH_DOC")

# Step 3: Frontend agent implements UI
FRONTEND_RESULT=$(cursor-agent --model gpt-4 "implement frontend UI based on: $ARCH_DOC")

# Step 4: QA agent writes tests
QA_RESULT=$(cursor-agent --model gpt-4 "write comprehensive tests for backend and frontend based on: $ARCH_DOC and $BACKEND_RESULT and $FRONTEND_RESULT")
```

### Task Dependency Graph

```bash
#!/bin/bash

# Define task dependencies
declare -A TASKS
TASKS[architecture]=""
TASKS[backend]="architecture"
TASKS[frontend]="architecture"
TASKS[database]="architecture"
TASKS[tests]="backend,frontend"
TASKS[deployment]="backend,frontend,tests"

# Execute tasks in dependency order
execute_task() {
  local task=$1
  local deps=${TASKS[$task]}
  
  # Wait for dependencies
  if [ -n "$deps" ]; then
    IFS=',' read -ra DEP_ARRAY <<< "$deps"
    for dep in "${DEP_ARRAY[@]}"; do
      wait_for_task "$dep"
    done
  fi
  
  # Execute task
  echo "Executing: $task"
  cursor-agent "complete task: $task"
  
  # Mark as complete
  echo "complete" > ".task-$task.status"
}

wait_for_task() {
  local task=$1
  while [ ! -f ".task-$task.status" ]; do
    sleep 1
  done
}

# Execute all tasks
for task in "${!TASKS[@]}"; do
  execute_task "$task" &
done

wait
```

## Handoff Protocols

Define how agents pass context and results to each other.

### Handoff Document Format

```bash
#!/bin/bash

create_handoff() {
  local from_agent=$1
  local to_agent=$2
  local results=$3
  
  cat > ".handoff-$from_agent-to-$to_agent.md" << EOF
# Handoff: $from_agent → $to_agent

## Completed Work
$results

## Context
$(git log -1 --pretty=format:"%h - %s")

## Files Modified
$(git diff --name-only)

## Next Steps
Complete the remaining work based on the above context.
EOF
}

# Example: Architecture → Backend
ARCH_RESULT=$(cursor-agent --model claude-3.5-sonnet "design API")
create_handoff "architecture" "backend" "$ARCH_RESULT"

# Backend agent reads handoff
cursor-agent --model claude-3.5-sonnet "@.handoff-architecture-to-backend.md implement backend"
```

### Context Preservation

```bash
#!/bin/bash

# Save context before handoff
save_context() {
  local agent=$1
  local context_file=".context-$agent.json"
  
  cat > "$context_file" << EOF
{
  "agent": "$agent",
  "completed": $(git diff --stat | wc -l),
  "files": [$(git diff --name-only | jq -R . | jq -s .)],
  "timestamp": "$(date -Iseconds)"
}
EOF
}

# Load context for next agent
load_context() {
  local agent=$1
  local context_file=".context-$agent.json"
  
  if [ -f "$context_file" ]; then
    cat "$context_file"
  else
    echo "{}"
  fi
}

# Architecture agent completes
save_context "architecture"

# Backend agent loads context
CONTEXT=$(load_context "architecture")
cursor-agent --model claude-3.5-sonnet "continue from context: $CONTEXT"
```

### Validation Before Handoff

```bash
#!/bin/bash

validate_handoff() {
  local agent=$1
  
  # Check if work is complete
  if ! npm test 2>/dev/null; then
    echo "Tests failing. $agent work incomplete."
    return 1
  fi
  
  # Check if files are formatted
  if ! npm run lint 2>/dev/null; then
    echo "Linting errors. $agent work incomplete."
    return 1
  fi
  
  # Check if documentation exists
  if [ ! -f "README.md" ]; then
    echo "Documentation missing. $agent work incomplete."
    return 1
  fi
  
  echo "$agent work validated. Ready for handoff."
  return 0
}

# Validate before handoff
if validate_handoff "backend"; then
  create_handoff "backend" "frontend" "$(git log -1)"
else
  echo "Handoff validation failed. Fix issues before proceeding."
  exit 1
fi
```

## Conflict Resolution

Handle disagreements between agents.

### Detecting Conflicts

```bash
#!/bin/bash

detect_conflicts() {
  # Check for conflicting changes
  CONFLICTS=$(git diff --check)
  
  if [ -n "$CONFLICTS" ]; then
    echo "Conflicts detected:"
    echo "$CONFLICTS"
    return 1
  fi
  
  # Check for logical conflicts
  BACKEND_API=$(grep -r "export.*function" src/backend/ | head -5)
  FRONTEND_USAGE=$(grep -r "api\." src/frontend/ | head -5)
  
  # Validate API usage matches definition
  # (simplified example)
  if ! validate_api_match "$BACKEND_API" "$FRONTEND_USAGE"; then
    echo "API mismatch detected"
    return 1
  fi
  
  return 0
}
```

### Conflict Resolution Strategies

#### 1. Human Arbitration

```bash
#!/bin/bash

resolve_conflict() {
  local conflict=$1
  
  echo "Conflict detected: $conflict"
  echo "Backend agent says: $(get_backend_decision)"
  echo "Frontend agent says: $(get_frontend_decision)"
  
  read -p "Choose resolution (backend/frontend/custom): " resolution
  
  case $resolution in
    backend)
      apply_backend_decision
      ;;
    frontend)
      apply_frontend_decision
      ;;
    custom)
      read -p "Enter custom resolution: " custom
      cursor-agent "resolve conflict: $conflict with: $custom"
      ;;
  esac
}
```

#### 2. Rule-Based Resolution

```bash
#!/bin/bash

resolve_by_rules() {
  local conflict=$1
  
  # Define resolution rules
  if [[ "$conflict" == *"API"* ]]; then
    # Backend owns API decisions
    apply_backend_decision
  elif [[ "$conflict" == *"UI"* ]]; then
    # Frontend owns UI decisions
    apply_frontend_decision
  elif [[ "$conflict" == *"architecture"* ]]; then
    # Architecture agent arbitrates
    ARCH_DECISION=$(cursor-agent --model claude-3.5-sonnet "resolve: $conflict")
    apply_decision "$ARCH_DECISION"
  fi
}
```

#### 3. Consensus Building

```bash
#!/bin/bash

build_consensus() {
  local conflict=$1
  
  # Get opinions from all relevant agents
  BACKEND_OPINION=$(cursor-agent --model claude-3.5-sonnet "opinion on: $conflict")
  FRONTEND_OPINION=$(cursor-agent --model gpt-4 "opinion on: $conflict")
  ARCH_OPINION=$(cursor-agent --model claude-3.5-sonnet "arbitrate: $conflict")
  
  # Find common ground
  CONSENSUS=$(cursor-agent "find consensus between: $BACKEND_OPINION and $FRONTEND_OPINION and $ARCH_OPINION")
  
  apply_decision "$CONSENSUS"
}
```

## Orchestration Patterns

### Sequential Pipeline

```bash
#!/bin/bash

# Agents execute one after another
ARCH_RESULT=$(cursor-agent --model claude-3.5-sonnet "design feature")
BACKEND_RESULT=$(cursor-agent --model claude-3.5-sonnet "implement: $ARCH_RESULT")
FRONTEND_RESULT=$(cursor-agent --model gpt-4 "implement UI: $ARCH_RESULT")
QA_RESULT=$(cursor-agent --model gpt-4 "test: $BACKEND_RESULT $FRONTEND_RESULT")
```

### Parallel Execution

```bash
#!/bin/bash

# Agents work simultaneously on independent tasks
cursor-agent --model claude-3.5-sonnet "design API" &
ARCH_PID=$!

cursor-agent --model gpt-4 "design UI mockups" &
UI_PID=$!

wait $ARCH_PID $UI_PID

# Merge results
cursor-agent "integrate API design and UI mockups"
```

### Hierarchical Delegation

```bash
#!/bin/bash

# Architecture agent delegates to specialists
ARCH_PLAN=$(cursor-agent --model claude-3.5-sonnet "create implementation plan")

# Break plan into tasks
TASKS=$(echo "$ARCH_PLAN" | grep -E "^- " | sed 's/^- //')

# Delegate each task to appropriate agent
for task in $TASKS; do
  if [[ "$task" == *"backend"* ]]; then
    cursor-agent --model claude-3.5-sonnet "complete: $task" &
  elif [[ "$task" == *"frontend"* ]]; then
    cursor-agent --model gpt-4 "complete: $task" &
  fi
done

wait
```

## Best Practices

1. **Clear Role Definitions**: Each agent should have well-defined responsibilities
2. **Explicit Handoffs**: Document what's being passed between agents
3. **Validate Before Handoff**: Ensure work is complete and correct
4. **Handle Conflicts Early**: Detect and resolve conflicts before they compound
5. **Monitor Progress**: Track what each agent has completed
6. **Maintain Context**: Preserve context across handoffs
7. **Log Everything**: Keep audit trails for debugging

## Next Steps

- Review example loops: [Examples](examples/)
- Explore agent patterns: [Patterns](patterns/)

