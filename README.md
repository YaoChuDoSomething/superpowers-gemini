# superpowers-gemini

> Gemini CLI Agent template: integrates [obra/superpowers](https://github.com/obra/superpowers) skills with [google-gemini/gemini-cli](https://github.com/google-gemini/gemini-cli) native mechanisms.

## Quick Start

```bash
git clone https://github.com/YaoChuDoSomething/superpowers-gemini.git my-project
cd my-project

# Init submodules (superpowers + antigravity-awesome-skills)
git submodule update --init --recursive

# Sync skills into .gemini/skills/
bash .gemini/scripts/sync-skills.sh

# Verify setup (41 checks)
bash .gemini/scripts/test-integration.sh

# Start Gemini CLI
gemini
```

## Agent Architecture

| Directory | Agent | Purpose |
|-----------|-------|---------|
| `.agent/` | Antigravity IDE Agent | IDE integration (Antigravity UI) |
| `.gemini/` | Gemini-CLI-Agent | Terminal `gemini` command |

## Slash Commands

| Command | Skill Invoked |
|---------|---------------|
| `/brainstorm <description>` | superpowers:brainstorming |
| `/write-plan <design>` | superpowers:writing-plans |
| `/execute-plan <plan>` | superpowers:subagent-driven-development |
| `/debug <problem>` | superpowers:systematic-debugging |
| `/review <target>` | superpowers:requesting-code-review |
| `/finish-branch` | superpowers:finishing-a-development-branch |
| `/quality-gate` | pytest + ruff + ty + radon |

## MCP Servers

- **context7** — library documentation lookup
- **sequential-thinking** — structured multi-step reasoning  
- **repomix** — codebase context bundling

## Skills

After running `sync-skills.sh`:
- **14 Superpowers skills** (physical copies from `.local/superpowers/`)
- **6 Antigravity-Awesome tool skills** (symlinks from `.local/antigravity-awesome-skills/`)

## Workflow

```
/brainstorm → /write-plan → /execute-plan (TDD) → /quality-gate → /review → /finish-branch
```

## Submodules

- `.local/superpowers` → [obra/superpowers](https://github.com/obra/superpowers)
- `.local/antigravity-awesome-skills` → [sickn33/antigravity-awesome-skills](https://github.com/sickn33/antigravity-awesome-skills)
