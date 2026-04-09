---
name: commit
description: "Smart git commit — analyze changes, create meaningful commit messages. Use when user says 'commit', 'save changes', or asks to commit."
allowed-tools: [Bash, Read, Grep, Glob]
---

# Smart Git Commit

Analyze all staged and unstaged changes, then create a well-structured commit.

## Procedure

1. **Survey changes** (run in parallel):
   - `git status` — see all untracked/modified files
   - `git diff` — see unstaged changes
   - `git diff --cached` — see staged changes
   - `git log --oneline -5` — recent commit style reference

2. **Analyze changes**:
   - Classify: new feature / enhancement / bugfix / refactor / docs / test / chore
   - Group related changes into logical units
   - Check for files that should NOT be committed (.env, credentials, etc.)

3. **Stage and commit**:
   - Stage relevant files with `git add`
   - Write commit message following the repo's existing style
   - Format: concise subject (50 chars), focus on WHY not WHAT
   - Run `git commit -m "message"`
   - Verify with `git status`

## Rules

- NEVER commit .env, credentials, secrets, or API keys — WARN the user
- NEVER use `--no-verify` or skip hooks unless user explicitly asks
- NEVER amend commits that have been pushed to remote
- NEVER force push to main/master
- If no changes exist, say so — don't create empty commits
- Match the repository's existing commit message style

## Language

- Respond to the user in the same language they use. Default to Simplified Chinese (简体中文).
- Commit messages remain in English.

$ARGUMENTS
