---
name: agent-memory-audit
description: "Use when checking agent-memory completeness, consistency, or staleness. Also use when agent behavior seems inconsistent with project rules."
---

# Agent Memory Audit

Audit the agent-memory system in the current project.

## When to Use

- Before starting a major development session (quick health check)
- After a long development break (check for stale info)
- When agent behavior seems inconsistent with project rules

## Steps

1. Check directory structure:
   - Verify `agent-memory/` exists
   - Check all expected files are present (project.md, rules/*.md, local/developer.local.md)
   - Check root-level entry files (AGENTS.md / CLAUDE.md)

2. Check `project.md`:
   - No unfilled `<!-- FILL -->` markers remaining
   - Current State section is up-to-date (not months old)
   - Key Decisions are still relevant

3. Check `rules/conventions.md`:
   - No unfilled markers
   - Rules match actual codebase behavior (spot-check 2-3 rules against code)

4. Check `rules/` for conflicts:
   - Scan all rules files for contradictory instructions
   - Check if rules reference tools/libraries the project doesn't use

5. Check `local/developer.local.md`:
   - Flag entries older than 3 months (may need cleanup)
   - Check for entries with "待补充" status

6. Report findings:
   - Missing files
   - Unfilled templates
   - Stale information
   - Rule conflicts
   - Suggested actions

## Output

A structured audit report with severity (error/warning/info) for each finding.
