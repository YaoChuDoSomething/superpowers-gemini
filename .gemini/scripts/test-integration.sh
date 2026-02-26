#!/usr/bin/env bash
# .gemini/scripts/test-integration.sh
# Integration tests for Gemini-CLI-Agent setup (41 checks)

set -uo pipefail

cd "$(git rev-parse --show-toplevel 2>/dev/null || pwd)"

PASS=0
FAIL=0

check() {
    local name="$1"; shift
    if "$@" &>/dev/null 2>&1; then
        echo "  ✅ ${name}"; PASS=$((PASS+1))
    else
        echo "  ❌ ${name}"; FAIL=$((FAIL+1))
    fi
}

echo "=== Gemini-CLI-Agent Integration Tests ==="
echo ""

echo "── Directory Structure ──"
check ".gemini/ exists" test -d .gemini
check ".gemini/skills/ exists" test -d .gemini/skills
check ".gemini/commands/ exists" test -d .gemini/commands
check ".gemini/scripts/ exists" test -d .gemini/scripts
check ".gemini/workflows/ exists" test -d .gemini/workflows

echo ""
echo "── Superpowers Skills (physical copies, not symlinks) ──"
check "≥14 skills total" bash -c '[[ $(ls .gemini/skills/ | wc -l) -ge 14 ]]'
check "brainstorming (physical)" bash -c '[ ! -L .gemini/skills/brainstorming ] && [ -f .gemini/skills/brainstorming/SKILL.md ]'
check "writing-plans (physical)" bash -c '[ ! -L .gemini/skills/writing-plans ] && [ -f .gemini/skills/writing-plans/SKILL.md ]'
check "systematic-debugging (physical)" bash -c '[ ! -L .gemini/skills/systematic-debugging ] && [ -f .gemini/skills/systematic-debugging/SKILL.md ]'
check "test-driven-development (physical)" bash -c '[ ! -L .gemini/skills/test-driven-development ] && [ -f .gemini/skills/test-driven-development/SKILL.md ]'
check "using-superpowers (physical)" bash -c '[ ! -L .gemini/skills/using-superpowers ] && [ -f .gemini/skills/using-superpowers/SKILL.md ]'

echo ""
echo "── Antigravity Tool Skills (symlinks → .local/antigravity-awesome-skills) ──"
check "python-testing-patterns (symlink)" bash -c '[ -L .gemini/skills/python-testing-patterns ] && [ -f .gemini/skills/python-testing-patterns/SKILL.md ]'
check "lint-and-validate (symlink)" bash -c '[ -L .gemini/skills/lint-and-validate ] && [ -f .gemini/skills/lint-and-validate/SKILL.md ]'
check "concise-planning (symlink)" bash -c '[ -L .gemini/skills/concise-planning ] && [ -f .gemini/skills/concise-planning/SKILL.md ]'
check "git-pushing (symlink)" bash -c '[ -L .gemini/skills/git-pushing ] && [ -f .gemini/skills/git-pushing/SKILL.md ]'
check "kaizen (symlink)" bash -c '[ -L .gemini/skills/kaizen ] && [ -f .gemini/skills/kaizen/SKILL.md ]'
check "code-review-checklist (symlink)" bash -c '[ -L .gemini/skills/code-review-checklist ] && [ -f .gemini/skills/code-review-checklist/SKILL.md ]'

echo ""
echo "── Slash Commands (TOML) ──"
check "brainstorm.toml" test -f .gemini/commands/brainstorm.toml
check "write-plan.toml" test -f .gemini/commands/write-plan.toml
check "execute-plan.toml" test -f .gemini/commands/execute-plan.toml
check "debug.toml" test -f .gemini/commands/debug.toml
check "review.toml" test -f .gemini/commands/review.toml
check "finish-branch.toml" test -f .gemini/commands/finish-branch.toml
check "quality-gate.toml" test -f .gemini/commands/quality-gate.toml
check "TOML syntax valid" bash -c 'for f in .gemini/commands/*.toml; do python3 -c "import tomllib; tomllib.load(open(\"$f\",\"rb\"))" 2>/dev/null || exit 1; done'

echo ""
echo "── Settings + MCP ──"
check "settings.json exists" test -f .gemini/settings.json
check "settings.json valid JSON" python3 -c "import json; json.load(open('.gemini/settings.json'))"
check "has context7" python3 -c "import json; d=json.load(open('.gemini/settings.json')); assert 'context7' in d['mcpServers']"
check "has sequential-thinking" python3 -c "import json; d=json.load(open('.gemini/settings.json')); assert 'sequential-thinking' in d['mcpServers']"
check "has repomix" python3 -c "import json; d=json.load(open('.gemini/settings.json')); assert 'repomix' in d['mcpServers']"
check "has SessionStart hook" python3 -c "import json; d=json.load(open('.gemini/settings.json')); assert 'SessionStart' in d['hooks']"

echo ""
echo "── Scripts ──"
check "session-start.sh executable" test -x .gemini/scripts/session-start.sh
check "load-skill.sh executable" test -x .gemini/scripts/load-skill.sh
check "sync-skills.sh executable" test -x .gemini/scripts/sync-skills.sh
check "session-start JSON output" bash -c 'bash .gemini/scripts/session-start.sh | python3 -c "import json,sys; d=json.load(sys.stdin); assert \"hookSpecificOutput\" in d"'
check "load-skill lists skills" bash -c 'bash .gemini/scripts/load-skill.sh | grep -q "brainstorming"'

echo ""
echo "── Workflows ──"
check "feature-development.md" test -f .gemini/workflows/feature-development.md
check "bug-fix.md" test -f .gemini/workflows/bug-fix.md

echo ""
echo "── Agent Separation ──"
check ".agent/ exists (Antigravity-Agent)" test -d .agent
check ".agent/GEMINI.md exists" test -f .agent/GEMINI.md
check ".gemini/GEMINI.md non-empty" bash -c '[[ -s ".gemini/GEMINI.md" ]]'

echo ""
echo "══════════════════════════════════════"
echo "Results: ${PASS} passed, ${FAIL} failed"
[[ $FAIL -eq 0 ]] && echo "🎉 All tests passed!" && exit 0 || echo "⚠️  Some tests failed." && exit 1
