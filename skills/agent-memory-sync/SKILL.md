---
name: agent-memory-sync
description: "Use when updating agent-memory rule templates to the latest version. Also use when new rule files need to be added to an existing project."
---

# Agent Memory Sync

Update the agent-memory rule templates to the latest version without losing project-specific content.

## When to Use

- After updating the agent-memory template source
- When you want new rule files (e.g., `backend/node.md`) added to an existing project
- Periodic maintenance to keep rules current

## Steps

1. Locate the template source (`agent-memory/` from the original template location).
2. For each file in the template:
   - If the file doesn't exist in the project → copy it
   - If the file exists in the project AND contains `<!-- FILL -->` markers → overwrite (it hasn't been customized)
   - If the file exists AND has been filled in → skip (don't overwrite user content)
3. For `project.md` and `rules/conventions.md` → NEVER overwrite (always project-specific).
4. For `local/developer.local.md` → NEVER touch.
5. Check for new files in template that don't exist in project (e.g., new `backend/` rules).
6. Report what was synced, what was skipped, and why.

## Output

A sync report showing which files were updated, which were skipped, and any new files added.
