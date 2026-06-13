---
name: agent-memory-init
description: "Use proactively when entering a project repo that has no agent-memory/ directory and no AGENTS.md, especially when the user is starting non-trivial work. Initializes the memory by auto-deriving tech stack from package manifests and asking only what's not derivable."
---

# Agent Memory Init

Bootstrap the agent-memory system for the current project, **without asking the user for anything that can be read from code**.

## When to Use

- Project has no `agent-memory/` directory and no `AGENTS.md` at the repo root
- User is about to start non-trivial work and would benefit from team-shared memory
- After cloning a repo that uses agent-memory but the directory is missing (re-init)

## Steps

### 1. Pre-flight
Check the current directory:
- If `agent-memory/` already exists → stop and tell the user; suggest `/agent-memory-audit` instead
- If not inside a git repo → ask whether to proceed (memory works best when committed)

### 2. Auto-derive what code can tell you
**Do not ask the user any of these — read them yourself.**

Probe for and parse:
- `package.json` → name, runtime (node/bun/deno), framework (look at deps for react/vue/next/etc), scripts (dev/build/test/lint)
- `pyproject.toml` / `requirements.txt` → Python version, framework (fastapi/django/flask)
- `Cargo.toml` → Rust edition + key crates
- `go.mod` → Go version + key modules
- `Makefile` / `justfile` / `Taskfile.yml` → command shortcuts
- `tsconfig.json` → TS strictness
- `.tool-versions` / `mise.toml` / `.nvmrc` → toolchain versions
- `README.md` → first paragraph (project description)
- `docker-compose.yml` / `Dockerfile` → runtime services

Build an internal summary. Use it to fill `AGENTS.md` (command table, one-liner description).

### 3. Ask only what's not derivable

Ask the user **at most 3 questions** in a single AskUserQuestion call:

1. **Current state** (one sentence): what milestone / what you're working on now
2. **Top conventions** (1-2 most important project-specific rules that ESLint/CI can't enforce)
3. **Optional**: any active blocker or external dependency the agent should know about

If they say "I'll fill it in later" → leave `<!-- FILL -->` markers and continue.

### 4. Copy template files

The plugin's templates live under `${CLAUDE_PLUGIN_ROOT}/templates/` (the agent-memory plugin install location). Copy:

| From | To | Note |
|------|----|------|
| `${PLUGIN}/templates/AGENTS.md` | `<project>/AGENTS.md` | Pre-fill commands and one-liner from step 2 |
| `${PLUGIN}/templates/CLAUDE.md` | `<project>/CLAUDE.md` | Verbatim (3-line pointer) |
| `${PLUGIN}/templates/.cursorrules` | `<project>/.cursorrules` | Verbatim |
| `${PLUGIN}/templates/GEMINI.md` | `<project>/GEMINI.md` | Verbatim |
| `${PLUGIN}/templates/agent-memory/` | `<project>/agent-memory/` | Whole directory; pre-fill `current-state.md` and `conventions.md` |

Do not overwrite existing files at the destination — abort and report instead.

### 5. Wire .gitignore
Append to `<project>/.gitignore` (create if missing):
```
agent-memory/local/
```
Local experience is per-developer, never committed.

### 6. Seed one example decision (optional, ask first)
If the user has time, ask: "want to record one key decision now? (e.g. why you chose this stack)" — if yes, create `agent-memory/decisions/YYYY-MM-<slug>.md` from the template.

### 7. Report

Output a short summary:
- ✅ Files created (list)
- 📝 Still needs filling: any remaining `<!-- FILL -->` markers, with file:line
- 🪝 Next step suggestion: "run `/agent-memory-audit` in a week to catch drift"

## What This Skill Does NOT Do

- Does not ask for tech stack / commands / file layout — those are derived
- Does not generate generic code-style rules (ESLint/Prettier handle that)
- Does not install hooks automatically — those are documented as opt-in
- Does not commit anything — leaves staging to the user

## Output

A fully scaffolded `agent-memory/` structure with auto-derived facts pre-filled and only the human-only fields left for the user to complete.
