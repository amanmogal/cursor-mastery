# Agent Loop Patterns

Understanding agent loop patterns is fundamental to effective AI-assisted development. This guide covers the HumanLayer 12-Factor Agents framework and common loop patterns.

## HumanLayer 12-Factor Agents Framework

The HumanLayer framework provides a structured approach to building reliable agent workflows.

### 1. State Management

Track agent progress and maintain context across iterations.

**Key Principles:**
- Maintain explicit state about what has been completed
- Track current step in the workflow
- Store intermediate results for reference
- Enable state persistence for interruption/resume

**Example:**
```bash
# State file: .agent-state.json
{
  "currentTask": "refactor-authentication",
  "completedSteps": ["analyze-code", "write-tests"],
  "remainingSteps": ["refactor-code", "verify-tests"],
  "iteration": 3
}
```

### 2. Tool Execution

Run commands and collect results systematically.

**Best Practices:**
- Execute tools in isolation
- Capture both stdout and stderr
- Return structured results
- Handle tool failures gracefully

**Example:**
```bash
# Agent executes: npm test
# Captures: exit code, output, errors
# Returns: structured result for next iteration
```

### 3. Feedback Injection

Update agent context with outcomes from previous iterations.

**Pattern:**
1. Execute action
2. Capture result
3. Inject result into next agent prompt
4. Agent adapts based on feedback

**Example:**
```bash
# Iteration 1
cursor-agent "write tests for UserService"

# Iteration 2 (with feedback)
cursor-agent "previous tests failed with error: 'User not found'. Fix the tests and implementation"
```

### 4. Human-in-the-Loop

Implement review gates before critical actions.

**When to Require Human Approval:**
- File deletions
- Database migrations
- Production deployments
- Large refactorings (>100 lines changed)
- Security-sensitive changes

**Example:**
```bash
# Agent proposes changes
cursor-agent "refactor authentication module"

# Human reviews diff
git diff

# Human approves or requests changes
cursor-agent "apply these changes but keep the existing error handling"
```

### 5. Audit Trails

Log all actions for debugging and accountability.

**What to Log:**
- Agent commands executed
- Files modified
- Tools called
- Results obtained
- Errors encountered
- Human approvals/rejections

**Example:**
```bash
# Audit log: .agent-audit.log
[2024-01-15 10:30:00] Agent: "refactor authentication"
[2024-01-15 10:30:15] Modified: src/auth/user-service.ts
[2024-01-15 10:30:20] Executed: npm test
[2024-01-15 10:30:25] Result: Tests passed
[2024-01-15 10:30:30] Human: Approved changes
```

## Loop Patterns

### Single-Agent Iterative Loop

The most common pattern: one agent iterates until success.

**Flow:**
1. Agent generates code
2. Tests run automatically
3. If tests fail, feedback injected
4. Agent fixes issues
5. Repeat until tests pass

**Example:**
```bash
#!/bin/bash
MAX_ITERATIONS=5
ITERATION=0

while [ $ITERATION -lt $MAX_ITERATIONS ]; do
  echo "Iteration $ITERATION"
  
  # Agent generates/updates code
  cursor-agent "implement UserService.getUser() method"
  
  # Run tests
  npm test
  
  if [ $? -eq 0 ]; then
    echo "Success!"
    break
  fi
  
  # Inject test failure feedback
  TEST_OUTPUT=$(npm test 2>&1)
  cursor-agent "tests failed: $TEST_OUTPUT. Fix the implementation."
  
  ITERATION=$((ITERATION + 1))
done
```

### Multi-Agent Handoff Loop

Different agents handle different phases, passing context between them.

**Flow:**
1. Architecture Agent designs solution
2. Frontend Agent implements UI
3. Backend Agent implements API
4. QA Agent writes tests
5. Each agent hands off to next

**Example:**
```bash
# Architecture Agent
ARCH_DOC=$(cursor-agent --model claude-3.5-sonnet "design API for user management")

# Frontend Agent
cursor-agent --model gpt-4 "implement frontend for: $ARCH_DOC"

# Backend Agent
cursor-agent --model claude-3.5-sonnet "implement backend API: $ARCH_DOC"

# QA Agent
cursor-agent --model gpt-4 "write tests for frontend and backend based on: $ARCH_DOC"
```

### Parallel Agent Loops

Multiple agents work simultaneously on different tasks.

**Use Cases:**
- Writing tests while implementing features
- Refactoring multiple modules simultaneously
- Generating documentation while coding

**Example:**
```bash
# Run agents in parallel
cursor-agent "implement UserService" &
PID1=$!

cursor-agent "write tests for UserService" &
PID2=$!

cursor-agent "generate documentation for UserService" &
PID3=$!

# Wait for all to complete
wait $PID1 $PID2 $PID3

# Merge results
cursor-agent "integrate implementation, tests, and documentation"
```

### Interruption and Resume

Safely stop and restart agent loops.

**Requirements:**
- Save state before interruption
- Log current progress
- Enable resumption from saved state
- Handle partial changes gracefully

**Example:**
```bash
# Save state before interruption
echo '{
  "task": "refactor-auth",
  "completedFiles": ["user-service.ts"],
  "remainingFiles": ["auth-service.ts", "token-service.ts"],
  "iteration": 2
}' > .agent-state.json

# Later, resume
STATE=$(cat .agent-state.json)
cursor-agent "resume from state: $STATE"
```

## Choosing the Right Pattern

### Use Single-Agent Loop When:
- Task is straightforward
- One expertise area needed
- Quick iteration desired
- Low complexity

### Use Multi-Agent Handoff When:
- Multiple expertise areas required
- Clear phase boundaries exist
- Specialized knowledge needed per phase
- Quality requires specialization

### Use Parallel Loops When:
- Tasks are independent
- Time is critical
- Resources available
- No dependencies between tasks

### Use Interruption/Resume When:
- Long-running tasks
- Unpredictable duration
- Need to pause for review
- External dependencies

## Best Practices

1. **Set Iteration Limits**: Prevent infinite loops
2. **Monitor Progress**: Track what's been accomplished
3. **Inject Feedback**: Always provide results from previous iterations
4. **Require Human Review**: For critical or risky changes
5. **Log Everything**: Maintain audit trails
6. **Handle Failures**: Gracefully handle errors and retry
7. **Validate Results**: Check agent outputs before proceeding

## Common Pitfalls

1. **Infinite Loops**: Agent keeps trying same failing approach
2. **Context Loss**: Not injecting feedback between iterations
3. **No Human Oversight**: Trusting agent completely with critical changes
4. **State Loss**: Not saving progress before interruption
5. **Poor Handoffs**: Multi-agent workflows lose context between agents

## Next Steps

- Learn context management: [Context Management](02-Context-Management.md)
- Set up guardrails: [Guardrails](03-Guardrails.md)
- Orchestrate multiple agents: [Multi-Agent Orchestration](04-Multi-Agent-Orchestration.md)

