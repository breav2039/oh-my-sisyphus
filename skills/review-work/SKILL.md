---
name: review-work
description: "Post-implementation review. Run after completing significant work to catch issues before delivery. Checks code quality, goal alignment, security, and correctness."
allowed-tools: [Read, Grep, Glob, Bash, Task]
---

# Post-Implementation Review

After completing significant implementation work, run this comprehensive review.

## Procedure

Launch the following review checks (use subagents in parallel where possible):

### 1. Goal Verification
- Re-read the original user request
- Check every requirement is addressed
- Identify anything that was asked for but not implemented

### 2. Code Quality
- Check for type errors: run the project's type checker (tsc, pyright, etc.)
- Check for lint errors: run the project's linter
- Look for AI code smells:
  - Unnecessary comments ("This function does X")
  - Over-abstraction (wrapper functions that add no value)
  - Inconsistent naming with existing codebase
  - Dead code or unused imports

### 3. Security Check
- Scan for hardcoded secrets, API keys, passwords
- Check for SQL injection, XSS, path traversal vulnerabilities
- Verify authentication/authorization on new endpoints
- Check for sensitive data in logs or error messages

### 4. Testing
- Run existing tests: `npm test` / `pytest` / project's test command
- Verify new code has test coverage (if project has tests)
- Check for broken tests caused by changes

### 5. Build Verification
- Run the project's build command
- Verify no warnings or errors

## Output

```
## Review Results

### Goal Alignment: [PASS/FAIL]
[Details]

### Code Quality: [PASS/FAIL]  
[Details]

### Security: [PASS/FAIL]
[Details]

### Tests: [PASS/FAIL]
[Details]

### Build: [PASS/FAIL]
[Details]

### Overall: [PASS/FAIL]
[Action items if FAIL]
```

## Language

- Respond to the user in the same language they use. Default to Simplified Chinese (简体中文).

$ARGUMENTS
