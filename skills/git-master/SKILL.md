---
name: git-master
description: "Advanced git operations — rebase, squash, cherry-pick, history search, blame, bisect. Use for any non-trivial git task beyond simple commit/push."
allowed-tools: [Bash, Read, Grep]
---

# Git Master

Handle advanced git operations with safety checks.

## Available Operations

### History Search
- `git log --oneline --all --grep="<pattern>"` — search commit messages
- `git log -S "<code>" --oneline` — find when code was added/removed
- `git blame <file>` — who wrote what
- `git bisect` — find the commit that introduced a bug

### Branch Management
- Rebase: `git rebase <branch>` (with conflict resolution)
- Squash: `git rebase -i` equivalent using `git reset --soft` + recommit
- Cherry-pick: `git cherry-pick <commit>`

### Safety Rules

1. **NEVER** force push to main/master without explicit user confirmation + warning
2. **ALWAYS** check `git status` before any destructive operation
3. **ALWAYS** verify the current branch before rebase/reset
4. **NEVER** use `git rebase -i` (requires interactive input — use alternative approaches)
5. **ALWAYS** stash uncommitted changes before rebase
6. For squash: prefer `git reset --soft HEAD~N && git commit` over interactive rebase
7. **ALWAYS** show the user what will happen before executing destructive commands

### Conflict Resolution
1. Identify conflicting files from git output
2. Read each conflicted file
3. Resolve conflicts preserving both sides' intent
4. Stage resolved files
5. Continue rebase/merge

## Language

- Respond to the user in the same language they use. Default to Simplified Chinese (简体中文).

$ARGUMENTS
