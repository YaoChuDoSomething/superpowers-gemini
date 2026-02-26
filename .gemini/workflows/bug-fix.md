---
description: Systematic bug fix workflow for Gemini-CLI-Agent
---

# Bug Fix Workflow

## When to Activate

Bug report, test failure, unexpected behavior, error message, `/debug` invocation.

## Steps

1. `/debug <problem description>` — superpowers:systematic-debugging
   - 4 phases: Understand → Locate → Fix → Verify
   - DON'T guess; gather evidence first (logs, stack traces, reproduction steps)

2. Write regression test FIRST (TDD)

   ```bash
   uv run pytest tests/test_<area>.py::test_regression_<issue> -v
   # This MUST FAIL at this point
   ```

3. Implement minimal fix

   ```bash
   uv run pytest tests/test_<area>.py::test_regression_<issue> -v
   # This MUST PASS now
   ```

4. `/quality-gate` — full suite

   ```bash
   bash scripts/quality-gate.sh
   ```

5. `/review staged` — superpowers:verification-before-completion

6. Commit with root cause in message

   ```bash
   git commit -m "fix(<scope>): <root cause> and <solution>"
   ```

## Anti-Patterns

- ❌ Fix symptoms before finding root cause
- ❌ Skip regression test (it's the proof it's fixed)
- ❌ Mark done without full suite passing
- ❌ Commit without quality gate green
