#!/usr/bin/env bash
# .gemini/scripts/sync-skills.sh
# Sync .gemini/skills/: physical copy Superpowers + symlink Antigravity-Awesome tool skills

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"
GEMINI_SKILLS="${PROJECT_ROOT}/.gemini/skills"
SUPERPOWERS_SKILLS="${PROJECT_ROOT}/.local/superpowers/skills"
ANTIGRAVITY_SKILLS="${PROJECT_ROOT}/.local/antigravity-awesome-skills/skills"

# Superpowers skills: physical copy (version-stable)
SUPERPOWERS_SKILL_NAMES=(
    brainstorming dispatching-parallel-agents executing-plans
    finishing-a-development-branch receiving-code-review requesting-code-review
    subagent-driven-development systematic-debugging test-driven-development
    using-git-worktrees using-superpowers verification-before-completion
    writing-plans writing-skills
)

# Antigravity-Awesome tool skills: symlinks (QA & Essentials bundles)
TOOL_SKILL_LINKS=(
    python-testing-patterns
    lint-and-validate
    systematic-debugging
    test-driven-development
    concise-planning
    git-pushing
    kaizen
    verification-before-completion
    code-review-checklist
)

echo "=== Syncing Superpowers Skills (physical copy) ==="
for skill in "${SUPERPOWERS_SKILL_NAMES[@]}"; do
    src="${SUPERPOWERS_SKILLS}/${skill}"
    dst="${GEMINI_SKILLS}/${skill}"
    if [ ! -d "${src}" ]; then
        echo "  [WARN] Source not found: ${src}"
        continue
    fi
    rm -rf "${dst}"
    cp -r "${src}" "${dst}"
    echo "  [COPY] ${skill}"
done

echo ""
echo "=== Linking Antigravity-Awesome Tool Skills (symlinks) ==="
for skill in "${TOOL_SKILL_LINKS[@]}"; do
    src="${ANTIGRAVITY_SKILLS}/${skill}"
    dst="${GEMINI_SKILLS}/${skill}"

    # Skip if already covered by Superpowers copy
    if [ -d "${dst}" ] && [ ! -L "${dst}" ]; then
        echo "  [SKIP] ${skill} (physical copy exists from Superpowers)"
        continue
    fi

    if [ ! -d "${src}" ]; then
        echo "  [WARN] Antigravity source not found: ${src}"
        continue
    fi

    # Create or update symlink
    rm -f "${dst}"
    ln -s "${src}" "${dst}"
    echo "  [LINK] ${skill} → .local/antigravity-awesome-skills/skills/${skill}"
done

echo ""
echo "=== Summary ==="
total=$(ls "${GEMINI_SKILLS}/" | wc -l)
physical=$(find "${GEMINI_SKILLS}" -maxdepth 1 -type d ! -path "${GEMINI_SKILLS}" | wc -l)
symlinks=$(find "${GEMINI_SKILLS}" -maxdepth 1 -type l | wc -l)
echo "Total skills: ${total} (physical: ${physical}, symlinks: ${symlinks})"
echo "Done."
