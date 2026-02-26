#!/usr/bin/env bash
# .gemini/scripts/session-start.sh
# SessionStart hook for Gemini-CLI-Agent
# Output: JSON to stdout with hookSpecificOutput.additionalContext

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"
SKILLS_DIR="${PROJECT_ROOT}/.gemini/skills"
GEMINI_MD="${PROJECT_ROOT}/.gemini/GEMINI.md"

# Load project config
project_context=""
if [ -f "${GEMINI_MD}" ]; then
    project_context=$(cat "${GEMINI_MD}")
fi

# Load using-superpowers skill (core rule: invoke skill before action)
superpowers_context=""
if [ -f "${SKILLS_DIR}/using-superpowers/SKILL.md" ]; then
    superpowers_context=$(cat "${SKILLS_DIR}/using-superpowers/SKILL.md")
fi

# Build context string
additional_context="<EXTREMELY_IMPORTANT>
You are the Gemini-CLI-Agent running in the terminal via the \`gemini\` command.
Read and follow .gemini/GEMINI.md (NOT .agent/GEMINI.md).

${project_context}

## Superpowers Skills System
${superpowers_context}

## Available Skills (in .gemini/skills/)
$(ls "${SKILLS_DIR}/" 2>/dev/null | sort | tr '\n' ' ')

## Key Rule
ALWAYS read the relevant skill's SKILL.md before performing non-trivial actions.
Use /brainstorm for new features, /debug for bugs, /quality-gate before committing.
</EXTREMELY_IMPORTANT>"

# Output correct gemini-cli hook JSON format
python3 - <<PYEOF
import json
ctx = """${additional_context}"""
output = {
    "hookSpecificOutput": {
        "additionalContext": ctx
    },
    "systemMessage": "✅ Gemini-CLI-Agent initialized (Superpowers + Antigravity skills loaded)"
}
print(json.dumps(output))
PYEOF
