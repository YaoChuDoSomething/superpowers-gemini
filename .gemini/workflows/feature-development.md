---
description: Complete feature development workflow for Gemini-CLI-Agent
---

# Feature Development Workflow

## When to Activate

User says "build X", "add feature Y", "implement Z", "新增功能".

## Steps

1. `/brainstorm <description>` — superpowers:brainstorming
   - Clarify requirements, explore alternatives, identify constraints
   - Output: design decision in `docs/designs/YYYY-MM-DD-<name>.md`

2. Git worktree for isolation — superpowers:using-git-worktrees

   ```bash
   git worktree add ../worktrees/<name> -b feat/<name>
   ```

3. `/write-plan <design doc path>` — superpowers:writing-plans
   - Output: `docs/plans/YYYY-MM-DD-<name>.md`
   - Bite-sized tasks, exact file paths, commit instructions

4. `/execute-plan <plan doc path>` — superpowers:subagent-driven-development
   - TDD: failing test first → implement → verify pass
   - Commit after each completed task

5. `/quality-gate` — full suite

   ```bash
   bash scripts/quality-gate.sh
   ```

6. `/review staged` — superpowers:requesting-code-review

7. `/finish-branch` — superpowers:finishing-a-development-branch

## Rules

- NO skipping brainstorm for non-trivial work (3+ steps)
- ALWAYS TDD: red → green → refactor
- Commit after each task (not at end)
- Block if quality gate fails
