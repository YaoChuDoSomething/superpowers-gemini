# Gemini CLI Agent Configuration

> **This is the Gemini-CLI-Agent** (`.gemini/`). For IDE Agent rules, see `.agent/GEMINI.md`.

## Agent Identity

- **Runtime:** `gemini` terminal command
- **Skills:** `.gemini/skills/` (superpowers = physical copy; tool skills = symlinks → antigravity-awesome-skills)
- **Commands:** `/brainstorm` `/write-plan` `/execute-plan` `/debug` `/review` `/finish-branch` `/quality-gate`
- **MCP:** `context7`, `sequential-thinking`, `repomix`

## Mandatory Workflow

1. Non-trivial task → `/brainstorm <feature>` first
2. Design approved → `/write-plan <design>`
3. Implement with TDD (red → green → refactor)
4. Between tasks → quality gate + review
5. Before done → `/finish-branch`

## Quality Gate

```bash
bash scripts/quality-gate.sh
```

Tools: `pytest` (+ coverage), `ruff`, `ty`, `radon`

## Tool Stack

- Package manager: `uv` (NEVER pip/conda/poetry)
- Type check: `uv run ty check src/`
- Lint/format: `uv run ruff check --fix src/ && uv run ruff format src/`
- Complexity: `uv run radon cc src/ -s -a`
- Tests: `uv run pytest --cov=src --cov-report=term-missing`

## MCP Tools Available

| Tool | Use when |
|------|----------|
| `context7` | library docs, API reference lookup |
| `sequential-thinking` | structured multi-step reasoning |
| `repomix` | codebase context bundling |
