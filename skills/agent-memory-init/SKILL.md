---
name: agent-memory-init
description: "Use when initializing agent-memory for a new project or when the agent-memory directory is missing. Creates directory structure, templates, and root-level entry files."
---

# Agent Memory Init

Initialize the agent-memory system for the current project.

## When to Use

- New project that doesn't have `agent-memory/` yet
- After cloning a repo that uses agent-memory but the directory is missing

## Steps

1. Check if `agent-memory/` already exists. If yes, warn the user and stop.
2. Run `bash /path/to/agent-memory/create-agent-memory.sh` from the project root.
3. Copy `AGENTS.md`, `.cursorrules`, `GEMINI.md` from `agent-memory/` to project root.
4. Ask the user for project identity:
   - Project name
   - Tech stack (framework, language, build tool)
   - Key commands (dev, build, test)
5. Fill in `agent-memory/project.md` with the provided info.
6. Ask about project conventions (export style, state management, API approach, styling).
7. Fill in `agent-memory/rules/conventions.md` with the provided info.
8. Remove unused rule files (e.g., no frontend → delete `rules/frontend/`, no API → delete `rules/api-design.md`).
9. Fill in root-level `AGENTS.md` / `.cursorrules` / `GEMINI.md` with project name and key rules summary.
10. Report what was created and what still needs to be filled in (`rules/deploy.md`).

## Output

A fully scaffolded `agent-memory/` directory with all template files populated with project-specific information.
