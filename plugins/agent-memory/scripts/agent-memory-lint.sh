#!/usr/bin/env bash
# agent-memory-lint.sh — deterministic validator for an agent-memory tree.
#
# Automates the *static* parts of /agent-memory-audit: structure, unfilled
# FILL markers, MEMORY.md link integrity, and decisions hygiene. The judgement
# parts of the audit (drift vs code, staleness) stay in the skill — they need
# git/LLM reasoning and aren't deterministic.
#
# Usage:  bash agent-memory-lint.sh [project-root]    (default: current dir)
# Exit:   1 if any ERROR; 0 otherwise (WARNINGS/INFO do not fail the lint).
#
# Assumptions:
#   - The memory lives at <project-root>/agent-memory/ with AGENTS.md at root,
#     matching the layout that create-agent-memory.sh scaffolds.
#   - MEMORY.md links are relative to the agent-memory/ directory.
#   - HTML-comment lines (<!-- ... -->) in MEMORY.md are template examples and
#     are not treated as live links.
set -o pipefail

ROOT="${1:-.}"
MEM="$ROOT/agent-memory"

errors=()
warnings=()
infos=()
err()  { errors+=("$1"); }
warn() { warnings+=("$1"); }
info() { infos+=("$1"); }

# --- 1. Structure: required files/dirs must exist ---------------------------
[ -f "$ROOT/AGENTS.md" ]       || err "missing AGENTS.md (project root)"
[ -f "$MEM/MEMORY.md" ]        || err "missing agent-memory/MEMORY.md"
[ -f "$MEM/conventions.md" ]   || err "missing agent-memory/conventions.md"
[ -f "$MEM/current-state.md" ] || err "missing agent-memory/current-state.md"
[ -d "$MEM/decisions" ]        || err "missing agent-memory/decisions/ directory"

# --- 2. Unfilled FILL markers -----------------------------------------------
# AGENTS.md is the front door; leaving it unfilled is an error. The free-form
# memory files are allowed to be sparse, so FILL there is only a warning.
if [ -f "$ROOT/AGENTS.md" ] && grep -q '<!-- FILL' "$ROOT/AGENTS.md"; then
  err "AGENTS.md still has <!-- FILL --> markers — fill before committing"
fi
for f in conventions current-state; do
  if [ -f "$MEM/$f.md" ] && grep -q '<!-- FILL' "$MEM/$f.md"; then
    warn "$f.md has <!-- FILL --> markers (ok if intentionally sparse)"
  fi
done

# --- 3. MEMORY.md link integrity --------------------------------------------
# Pull every markdown link target from non-comment lines and check it resolves
# relative to agent-memory/. External URLs and bare anchors are skipped.
if [ -f "$MEM/MEMORY.md" ]; then
  while IFS= read -r target; do
    [ -e "$MEM/$target" ] || err "MEMORY.md links to missing file: $target"
  done < <(
    grep -v '<!--' "$MEM/MEMORY.md" \
      | grep -oE '\]\([^)]+\)' \
      | sed -E 's/^\]\(//; s/\)$//; s/#.*$//' \
      | grep -vE '^(https?://|mailto:|$)' \
      | sort -u
  )
fi

# --- 4. Decisions hygiene ---------------------------------------------------
# For each decision file (excluding README.md): filename convention, a Why
# section, and a recognized status.
if [ -d "$MEM/decisions" ]; then
  for f in "$MEM"/decisions/*.md; do
    [ -e "$f" ] || continue            # glob matched nothing
    base="$(basename "$f")"
    [ "$base" = "README.md" ] && continue

    case "$base" in
      [0-9][0-9][0-9][0-9]-[0-9][0-9]-*.md) ;;
      *) info "decision filename not YYYY-MM-*.md: $base" ;;
    esac

    grep -qiE '##[[:space:]]*(理由|Why)' "$f" \
      || warn "decision $base missing a '## 理由（Why）' section"

    grep -qE '状态.*(active|superseded|reverted)' "$f" \
      || warn "decision $base missing a recognized 状态 (active/superseded/reverted)"
  done
fi

# --- 5. Report --------------------------------------------------------------
ne=${#errors[@]}; nw=${#warnings[@]}; ni=${#infos[@]}

if [ "$ne" -eq 0 ] && [ "$nw" -eq 0 ] && [ "$ni" -eq 0 ]; then
  echo "✅ agent-memory looks healthy — no findings. ($ROOT)"
  exit 0
fi

print_section() { # title items...
  local title="$1"; shift
  [ "$#" -eq 0 ] && return
  printf '%s\n' "$title"
  printf '  - %s\n' "$@"
  printf '\n'
}

echo "agent-memory lint — $ROOT"
echo
[ "$ne" -gt 0 ] && print_section "ERRORS (must fix)"      "${errors[@]}"
[ "$nw" -gt 0 ] && print_section "WARNINGS (should fix)"  "${warnings[@]}"
[ "$ni" -gt 0 ] && print_section "INFO (consider)"        "${infos[@]}"
echo "Summary: $ne errors, $nw warnings, $ni info"

[ "$ne" -eq 0 ]
