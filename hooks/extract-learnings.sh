#!/usr/bin/env bash
# Stop hook: extract long-term-worth learnings from the session transcript
# using a headless Claude call, and append to agent-memory/local/developer.local.md.
#
# Replaces v1's grep-based capture-decision.sh / capture-bugfix.sh.
# Costs ~$0.01–0.05 per session, takes ~3–8s. Opt-in via .claude/settings.json.
#
# Hook input (stdin, JSON):
#   { "session_id": "...", "transcript_path": "...", "stop_hook_active": false }

set -euo pipefail

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"
LOG_FILE="${PROJECT_DIR}/agent-memory/local/developer.local.md"

# Guard: memory must be initialized
[ -f "$LOG_FILE" ] || exit 0

# Guard: don't loop on ourselves
INPUT=$(cat)
if echo "$INPUT" | grep -q '"stop_hook_active":[[:space:]]*true'; then
  exit 0
fi

TRANSCRIPT=$(echo "$INPUT" | sed -n 's/.*"transcript_path":[[:space:]]*"\([^"]*\)".*/\1/p')
[ -f "$TRANSCRIPT" ] || exit 0

# Guard: claude CLI must be available
command -v claude >/dev/null 2>&1 || exit 0

# Ask Claude itself what's worth remembering. Keep the prompt tight.
PROMPT='Read the attached Claude Code session transcript. Identify what is worth remembering long-term — non-obvious decisions, user corrections that reveal preferences, gotchas with real context, or commitments. Skip routine work.

Output rules:
- If nothing meaningful: output exactly the single token SKIP
- Otherwise: 1-4 bullet markdown items, each in this shape:
  - **<one-line title>** — <why it matters in one sentence, including specific file paths / commands / decisions>

Be terse. No preamble, no closing remarks. No emoji.'

# Pass the transcript to claude via stdin
RESULT=$(claude -p "$PROMPT" --input-format text < "$TRANSCRIPT" 2>/dev/null || echo "SKIP")

# If nothing learned, exit clean
if [ "$(echo "$RESULT" | tr -d '[:space:]')" = "SKIP" ] || [ -z "$RESULT" ]; then
  exit 0
fi

# Append a dated section
TIMESTAMP=$(date '+%Y-%m-%d %H:%M')
{
  printf '\n### [%s] auto-extracted\n' "$TIMESTAMP"
  printf '<!-- review and promote to conventions.md or decisions/ if cross-project value -->\n\n'
  printf '%s\n' "$RESULT"
} >> "$LOG_FILE"

exit 0
