# Refactoring Loop Example

This example demonstrates an iterative refactoring workflow using a single-agent loop pattern.

## Scenario

Refactor the authentication module to improve code quality, maintainability, and performance.

## Workflow

### Step 1: Initial Analysis

```bash
# Analyze current code structure
cursor-agent "analyze the authentication module in src/auth/ and identify refactoring opportunities"
```

**Output:**
- Identifies 3 files: user-service.ts, auth-service.ts, token-service.ts
- Finds code duplication in token validation
- Identifies performance issues in user lookup
- Notes missing error handling

### Step 2: Create Refactoring Plan

```bash
# Generate refactoring plan
PLAN=$(cursor-agent "create a detailed refactoring plan for the authentication module based on the analysis")
echo "$PLAN" > refactoring-plan.md
```

**Plan includes:**
1. Extract token validation into shared utility
2. Optimize user lookup with caching
3. Add comprehensive error handling
4. Write tests for refactored code

### Step 3: Iterative Refactoring Loop

```bash
#!/bin/bash

MAX_ITERATIONS=10
ITERATION=0
STATE_FILE=".refactor-state.json"

# Initialize state
echo '{
  "task": "refactor-authentication",
  "files": ["user-service.ts", "auth-service.ts", "token-service.ts"],
  "completed": [],
  "currentFile": "user-service.ts",
  "iteration": 0
}' > "$STATE_FILE"

while [ $ITERATION -lt $MAX_ITERATIONS ]; do
  STATE=$(cat "$STATE_FILE")
  CURRENT_FILE=$(echo "$STATE" | jq -r '.currentFile')
  COMPLETED=$(echo "$STATE" | jq -r '.completed[]')
  
  echo "Iteration $((ITERATION + 1)): Refactoring $CURRENT_FILE"
  
  # Refactor current file
  cursor-agent "refactor $CURRENT_FILE according to refactoring-plan.md. Focus on: extract shared utilities, add error handling, improve performance."
  
  # Run tests
  if npm test 2>/dev/null; then
    echo "Tests passed. Moving to next file."
    
    # Update state
    echo "$STATE" | jq ".completed += [\"$CURRENT_FILE\"]" | jq '.currentFile = (.files | map(select(. as $f | (.completed | index($f)) == null)) | .[0])' > "$STATE_FILE"
    
    # Check if all files done
    REMAINING=$(echo "$STATE" | jq '.files | length - (.completed | length)')
    if [ "$REMAINING" -eq 0 ]; then
      echo "All files refactored successfully!"
      break
    fi
  else
    TEST_OUTPUT=$(npm test 2>&1)
    echo "Tests failed. Fixing issues..."
    cursor-agent "tests failed: $TEST_OUTPUT. Fix the issues in $CURRENT_FILE"
  fi
  
  ITERATION=$((ITERATION + 1))
done

if [ $ITERATION -eq $MAX_ITERATIONS ]; then
  echo "Max iterations reached. Review progress manually."
fi
```

### Step 4: Validation

```bash
# Final validation
cursor-agent "verify that all refactoring goals from refactoring-plan.md have been achieved"

# Run full test suite
npm test

# Check code coverage
npm run test:coverage

# Performance benchmark
npm run benchmark
```

## State Tracking

The refactoring loop maintains state in `.refactor-state.json`:

```json
{
  "task": "refactor-authentication",
  "files": ["user-service.ts", "auth-service.ts", "token-service.ts"],
  "completed": ["user-service.ts", "auth-service.ts"],
  "currentFile": "token-service.ts",
  "iteration": 5,
  "started": "2024-01-15T10:00:00Z",
  "lastUpdate": "2024-01-15T10:25:00Z"
}
```

## Key Features

1. **Iterative Approach**: Refactors one file at a time
2. **Test-Driven**: Validates changes after each iteration
3. **State Preservation**: Tracks progress for interruption/resume
4. **Error Recovery**: Fixes test failures automatically
5. **Completion Detection**: Stops when all files are done

## Benefits

- **Controlled Changes**: Small, incremental refactorings
- **Quality Assurance**: Tests validate each step
- **Resumable**: Can pause and resume safely
- **Auditable**: Full history of changes

## Variations

### Parallel Refactoring

Refactor multiple independent files simultaneously:

```bash
cursor-agent "refactor user-service.ts" &
cursor-agent "refactor auth-service.ts" &
cursor-agent "refactor token-service.ts" &

wait
```

### Multi-Agent Refactoring

Use specialized agents:

```bash
# Architecture agent plans
PLAN=$(cursor-agent --model claude-3.5-sonnet "create refactoring plan")

# Backend agent refactors
cursor-agent --model claude-3.5-sonnet "execute refactoring: $PLAN"

# QA agent validates
cursor-agent --model gpt-4 "write tests for refactored code"
```

