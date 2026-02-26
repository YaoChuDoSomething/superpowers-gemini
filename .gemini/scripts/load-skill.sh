#!/usr/bin/env bash
# .gemini/scripts/load-skill.sh
# List available skills or display a specific skill's content

SKILLS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../skills" && pwd)"

if [[ -z "${1:-}" ]]; then
    echo "Available skills in .gemini/skills/:"
    ls "${SKILLS_DIR}/" | sort | while read -r skill; do
        if [ -f "${SKILLS_DIR}/${skill}/SKILL.md" ]; then
            desc=$(grep -m1 "^description:" "${SKILLS_DIR}/${skill}/SKILL.md" 2>/dev/null | sed 's/^description: *//' | tr -d '"' || echo "")
            printf "  %-35s %s\n" "${skill}" "${desc}"
        fi
    done
    exit 0
fi

SKILL_FILE="${SKILLS_DIR}/${1}/SKILL.md"
if [[ -f "${SKILL_FILE}" ]]; then
    cat "${SKILL_FILE}"
else
    echo "Error: Skill '${1}' not found."
    echo ""
    bash "${BASH_SOURCE[0]}"
    exit 1
fi
