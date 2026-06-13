---
name: agent-memory-audit
description: "Use when checking agent-memory health: completeness, drift between memory claims and actual code, and staleness. Run periodically (every 1-2 weeks) or when agent behavior contradicts project rules."
---

# Agent Memory Audit

Audit the project's `agent-memory/` for completeness, drift, and staleness.

## When to Use

- Periodic health check (every 1-2 weeks)
- After a long development break
- When agent behavior contradicts what the memory says
- After a major refactor that may have invalidated stored facts

## Steps

### 0. Run the deterministic lint first
Steps 1, 2, 5, and 6 below are fully static — run them in one shot:
```bash
bash "${CLAUDE_PLUGIN_ROOT}/scripts/agent-memory-lint.sh" <project>
```
It checks structure, unfilled `<!-- FILL -->` markers, `MEMORY.md` link
integrity, and decisions hygiene, then exits non-zero if there are errors.
Use its output for those checks; spend your own reasoning on the parts a script
can't do — staleness (step 3) and drift vs. the actual code (step 4).

### 1. Structure check
Verify these exist:
- `<project>/AGENTS.md` (root)
- `<project>/agent-memory/MEMORY.md`
- `<project>/agent-memory/conventions.md`
- `<project>/agent-memory/current-state.md`
- `<project>/agent-memory/decisions/` (directory; may be empty)

Report missing files as **errors**.

### 2. Completeness check
Grep for unfilled markers in tracked memory files:
```bash
grep -rn '<!-- FILL' <project>/AGENTS.md <project>/agent-memory/
```
- `AGENTS.md` with FILL → **error**
- `conventions.md` with FILL → **warning** (acceptable if intentionally sparse)
- `current-state.md` with FILL → **warning**

### 3. Staleness check
- `current-state.md` last modified > 30 days ago → **warning**: "Likely stale — confirm with the team"
- Any decision file with `状态: active` last touched > 12 months ago → **info**: "Verify still active"

Use `git log -1 --format=%ar -- <file>` to get the last-modified-relative time.

### 4. Drift check (key value-add of v2)
Compare what memory claims vs what the code actually shows:

| Memory claim | Verification |
|---|---|
| AGENTS.md command table (e.g., `npm run dev`) | Check those scripts exist in `package.json` |
| AGENTS.md says framework X | Check it's in dependencies |
| conventions.md references library Y | Grep imports for Y |
| current-state.md mentions module Z | Check `Z/` exists in the tree |

Report mismatches as **warnings** with a suggested fix (e.g., "AGENTS.md lists `npm run dev` but package.json has `npm start` — update one or the other").

### 5. MEMORY.md link integrity
Every link in `MEMORY.md` must resolve to an existing file. Broken links → **error**.

### 6. Decisions hygiene
For each file in `decisions/` (excluding `README.md`):
- Filename matches `YYYY-MM-*.md` → **info** if not
- Contains `## Why` (or `## 理由`) section → **warning** if missing
- Status is one of: `active` / `superseded by ...` / `reverted` → **warning** if missing or unrecognized

### 7. Local file (private to developer)
- `local/developer.local.md` exists → ok
- Entries older than 3 months in `local/` → **info**: "Consider promoting valuable lessons to `conventions.md` or `decisions/`, deleting the rest"

### 8. Report

Produce a structured report:

```
agent-memory audit — <project> @ <date>

ERRORS (must fix)
  - <file:line> <issue>

WARNINGS (should fix)
  - <file:line> <issue> → <suggested action>

INFO (consider)
  - <issue>

Summary: <N errors, M warnings>. Run /agent-memory-audit again after fixes.
```

If everything is clean, say so explicitly: **"✅ Memory looks healthy. No findings."**

## Output

A structured audit report with severity tags. Do not auto-fix — let the user decide which findings matter.
