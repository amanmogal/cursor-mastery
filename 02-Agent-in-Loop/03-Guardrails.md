# Guardrails

Implement guardrails to ensure safe, controlled agent execution. This guide covers review gates, diff size limits, error handling, loop interruption, and cost management.

## Review Gates

Mandatory human approval before critical actions.

### When to Require Review

**Always Require Review:**
- File deletions
- Database schema changes
- Production deployments
- Security-related changes
- Breaking API changes
- Large refactorings (>100 lines)

**Optional Review:**
- Small bug fixes (< 20 lines)
- Documentation updates
- Test additions
- Formatting changes

### Implementing Review Gates

#### Pre-Commit Hook Example

```bash
#!/bin/bash
# .git/hooks/pre-commit

# Get changed files
CHANGED_FILES=$(git diff --cached --name-only)

# Check for critical changes
if echo "$CHANGED_FILES" | grep -qE "(database|migration|security)"; then
  echo "Critical changes detected. Human review required."
  echo "Files: $CHANGED_FILES"
  read -p "Approve changes? (y/n) " -n 1 -r
  echo
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    exit 1
  fi
fi
```

#### Agent-Side Review Gate

```bash
#!/bin/bash

# Agent proposes changes
PROPOSED_CHANGES=$(cursor-agent "refactor authentication module")

# Check diff size
DIFF_SIZE=$(git diff --stat | tail -1 | awk '{print $4}')

if [ "$DIFF_SIZE" -gt 100 ]; then
  echo "Large changes detected ($DIFF_SIZE lines). Review required."
  git diff
  read -p "Approve? (y/n) " -n 1 -r
  echo
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Changes rejected"
    git checkout .
    exit 1
  fi
fi
```

## Diff Size Limits

Keep changes small and reviewable.

### Size Guidelines

- **Small (< 50 lines)**: Safe to auto-apply
- **Medium (50-100 lines)**: Require review
- **Large (100-200 lines)**: Mandatory review
- **Very Large (> 200 lines)**: Break into smaller chunks

### Enforcing Limits

```bash
#!/bin/bash

MAX_DIFF_SIZE=100

# Get diff size
DIFF_SIZE=$(git diff --stat | tail -1 | awk '{print $4}' | sed 's/+//')

if [ "$DIFF_SIZE" -gt "$MAX_DIFF_SIZE" ]; then
  echo "Diff too large: $DIFF_SIZE lines (max: $MAX_DIFF_SIZE)"
  echo "Breaking into smaller chunks..."
  
  # Break into smaller changes
  cursor-agent "break this change into smaller, reviewable chunks"
fi
```

### Chunking Large Changes

```bash
#!/bin/bash

# Get list of files to change
FILES=$(git diff --name-only)

# Process files in batches
BATCH_SIZE=3
BATCH=0

for file in $FILES; do
  if [ $((BATCH % BATCH_SIZE)) -eq 0 ]; then
    echo "Processing batch $((BATCH / BATCH_SIZE + 1))"
    # Require review between batches
    read -p "Review batch? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
      break
    fi
  fi
  
  cursor-agent "refactor $file"
  BATCH=$((BATCH + 1))
done
```

## Error Handling

Catch and recover from agent mistakes.

### Error Detection

```bash
#!/bin/bash

set -e  # Exit on error

# Wrap agent command
if ! cursor-agent "your task"; then
  echo "Agent command failed"
  
  # Log error
  echo "$(date): Agent failed" >> .agent-errors.log
  
  # Attempt recovery
  cursor-agent "previous command failed. Analyze error and suggest fix."
  
  exit 1
fi
```

### Error Recovery Strategies

#### Automatic Retry

```bash
#!/bin/bash

MAX_RETRIES=3
RETRY_COUNT=0

while [ $RETRY_COUNT -lt $MAX_RETRIES ]; do
  if cursor-agent "your task"; then
    echo "Success"
    exit 0
  fi
  
  RETRY_COUNT=$((RETRY_COUNT + 1))
  ERROR=$(tail -20 .agent-output.log)
  
  echo "Attempt $RETRY_COUNT failed. Retrying with error context..."
  cursor-agent "previous attempt failed: $ERROR. Try a different approach."
  
  sleep 2
done

echo "Failed after $MAX_RETRIES attempts"
exit 1
```

#### Rollback on Error

```bash
#!/bin/bash

# Save current state
git stash

# Attempt change
if ! cursor-agent "your task"; then
  echo "Error detected. Rolling back..."
  git checkout .
  git stash pop
  
  # Report error
  cursor-agent "task failed. Analyze why and suggest alternative approach."
  
  exit 1
fi
```

### Error Logging

```bash
#!/bin/bash

LOG_FILE=".agent-execution.log"

log_error() {
  echo "[$(date)] ERROR: $1" >> "$LOG_FILE"
  echo "[$(date)] Command: $2" >> "$LOG_FILE"
  echo "[$(date)] Output: $3" >> "$LOG_FILE"
}

# Execute with error logging
OUTPUT=$(cursor-agent "your task" 2>&1)
EXIT_CODE=$?

if [ $EXIT_CODE -ne 0 ]; then
  log_error "Agent command failed" "your task" "$OUTPUT"
fi
```

## Loop Interruption

Safely exit infinite or stuck loops.

### Timeout Mechanism

```bash
#!/bin/bash

TIMEOUT=300  # 5 minutes
START_TIME=$(date +%s)

while true; do
  CURRENT_TIME=$(date +%s)
  ELAPSED=$((CURRENT_TIME - START_TIME))
  
  if [ $ELAPSED -gt $TIMEOUT ]; then
    echo "Timeout reached. Stopping agent loop."
    break
  fi
  
  # Agent iteration
  cursor-agent "continue task"
  
  sleep 5
done
```

### Iteration Limits

```bash
#!/bin/bash

MAX_ITERATIONS=10
ITERATION=0

while [ $ITERATION -lt $MAX_ITERATIONS ]; do
  echo "Iteration $((ITERATION + 1))/$MAX_ITERATIONS"
  
  # Check for success condition
  if npm test 2>/dev/null; then
    echo "Success!"
    break
  fi
  
  # Agent iteration
  cursor-agent "fix failing tests"
  
  ITERATION=$((ITERATION + 1))
done

if [ $ITERATION -eq $MAX_ITERATIONS ]; then
  echo "Max iterations reached. Stopping."
  exit 1
fi
```

### Stuck Loop Detection

```bash
#!/bin/bash

LAST_STATE=""
STUCK_COUNT=0
MAX_STUCK=3

while true; do
  CURRENT_STATE=$(git diff --stat | md5sum)
  
  if [ "$CURRENT_STATE" == "$LAST_STATE" ]; then
    STUCK_COUNT=$((STUCK_COUNT + 1))
    
    if [ $STUCK_COUNT -ge $MAX_STUCK ]; then
      echo "Agent appears stuck. Interrupting loop."
      break
    fi
  else
    STUCK_COUNT=0
  fi
  
  LAST_STATE=$CURRENT_STATE
  
  cursor-agent "continue task"
  sleep 5
done
```

### Graceful Interruption

```bash
#!/bin/bash

# Trap interrupt signal
trap 'cleanup' INT TERM

cleanup() {
  echo "Interrupt received. Saving state..."
  
  # Save current state
  echo "{
    \"task\": \"current-task\",
    \"iteration\": $ITERATION,
    \"lastChange\": \"$(git log -1 --oneline)\"
  }" > .agent-state.json
  
  echo "State saved. Use 'cursor-agent --resume' to continue."
  exit 0
}

# Main loop
while true; do
  cursor-agent "continue task"
  sleep 5
done
```

## Cost Management

Monitor and control token usage and expenditure.

### Token Estimation

```bash
#!/bin/bash

# Estimate tokens (rough approximation: 1 token ≈ 4 characters)
estimate_tokens() {
  local text="$1"
  local chars=$(echo "$text" | wc -c)
  echo $((chars / 4))
}

CONTEXT=$(cat src/file.ts)
ESTIMATED_TOKENS=$(estimate_tokens "$CONTEXT")

echo "Estimated tokens: $ESTIMATED_TOKENS"

if [ $ESTIMATED_TOKENS -gt 100000 ]; then
  echo "Warning: Large context. Consider reducing scope."
fi
```

### Cost Tracking

```bash
#!/bin/bash

COST_LOG=".agent-costs.log"

log_cost() {
  local tokens=$1
  local model=$2
  local cost_per_1k=$3
  
  local cost=$(echo "scale=4; $tokens * $cost_per_1k / 1000" | bc)
  
  echo "$(date),$model,$tokens,$cost" >> "$COST_LOG"
  
  echo "Cost: \$$cost for $tokens tokens"
}

# Example usage
TOKENS=5000
MODEL="claude-3.5-sonnet"
COST_PER_1K=0.003

log_cost $TOKENS $MODEL $COST_PER_1K
```

### Budget Limits

```bash
#!/bin/bash

DAILY_BUDGET=10.00  # $10 per day
COST_FILE=".daily-cost.txt"

# Load today's cost
if [ -f "$COST_FILE" ]; then
  TODAY_COST=$(cat "$COST_FILE")
else
  TODAY_COST=0
fi

# Estimate cost for this operation
ESTIMATED_COST=0.50

if (( $(echo "$TODAY_COST + $ESTIMATED_COST > $DAILY_BUDGET" | bc -l) )); then
  echo "Daily budget exceeded. Operation cancelled."
  exit 1
fi

# Execute operation
cursor-agent "your task"

# Update cost
NEW_COST=$(echo "$TODAY_COST + $ESTIMATED_COST" | bc)
echo "$NEW_COST" > "$COST_FILE"
```

### Model Selection for Cost

```bash
#!/bin/bash

# Select model based on task complexity and cost
TASK_COMPLEXITY="simple"  # simple, medium, complex

case $TASK_COMPLEXITY in
  simple)
    MODEL="gpt-3.5-turbo"  # Cheaper
    ;;
  medium)
    MODEL="claude-3-haiku"  # Balanced
    ;;
  complex)
    MODEL="claude-3.5-sonnet"  # More expensive but better
    ;;
esac

cursor-agent --model "$MODEL" "your task"
```

## Best Practices

1. **Always Review Critical Changes**: Never auto-apply security or production changes
2. **Set Reasonable Limits**: Balance safety with productivity
3. **Monitor Costs**: Track spending to avoid surprises
4. **Handle Errors Gracefully**: Implement recovery strategies
5. **Detect Stuck Loops**: Prevent infinite iterations
6. **Log Everything**: Maintain audit trails for debugging
7. **Break Large Changes**: Keep diffs reviewable

## Next Steps

- Learn multi-agent orchestration: [Multi-Agent Orchestration](04-Multi-Agent-Orchestration.md)
- Review example loops: [Examples](examples/)

