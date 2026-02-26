# Rules in WORKSPACE

## Core Development Philosophy

Utilize `@using-superpowers` as the core skills for the development process.
Apply `sequential-thinking` automatically when reasoning or complex logic is required.

---

## Workflow Orchestration

### 1. Plan Node Default

* Enter plan mode for ANY non-trivial task (3+ steps or architectural decisions)
* If something goes sideways, STOP and re-plan immediately don't keep pushing
* Use plan mode for verification steps, not just building
* Write detailed specs upfront to reduce ambiguity

### 2. Subagent Strategy

* Use subagents liberally to keep main context window clean
* Offload research, exploration, and parallel analysis to subagents
* For complex problems, throw more compute at it via subagents
* One task per subagent for focused execution

### 3. Self-Improvement Loop

* After ANY correction: update `.agent/tasks/lessons.md` with the pattern
* Ruthlessly iterate on these lessons until mistake rate drops
* Review lessons at session start for relevant project

### 4. Verification Before Done

* Never mark a task complete without proving it works
* Ask yourself: "Would a staff engineer approve this?"
* Run tests, check logs, demonstrate correctness

### 5. Autonomous Bug Fixing

* When given a bug report: just fix it without hand-holding
* Point at logs, errors, failing tests then resolve them

## Tool Stack

- `uv` (NEVER pip/conda/poetry)
- `uv run pytest --cov=src --cov-report=term-missing`
- `uv run ruff check --fix src/ && uv run ruff format src/`
- `uv run ty check src/`
- `uv run radon cc src/ -s -a`
