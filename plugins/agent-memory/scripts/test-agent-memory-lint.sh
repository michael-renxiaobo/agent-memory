#!/usr/bin/env bash
# Tests for agent-memory-lint.sh — a deterministic memory validator.
# Self-contained: builds throwaway fixtures under mktemp, asserts exit codes
# and report keywords. Run: bash test-agent-memory-lint.sh
set -uo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
LINT="$HERE/agent-memory-lint.sh"
PASS=0
FAIL=0

# --- assertions -------------------------------------------------------------
assert_exit() { # desc expected actual
  if [ "$2" = "$3" ]; then printf 'PASS: %s\n' "$1"; PASS=$((PASS + 1))
  else printf 'FAIL: %s (expected exit %s, got %s)\n' "$1" "$2" "$3"; FAIL=$((FAIL + 1)); fi
}
assert_contains() { # desc needle haystack
  if printf '%s' "$3" | grep -qF "$2"; then printf 'PASS: %s\n' "$1"; PASS=$((PASS + 1))
  else printf 'FAIL: %s (output missing: %s)\n' "$1" "$2"; FAIL=$((FAIL + 1)); fi
}

# --- fixture builder: a healthy agent-memory tree (zero findings) -----------
make_good() {
  local d="$1"
  mkdir -p "$d/agent-memory/decisions"
  printf '# AGENTS\n\n项目一句话说明。\n' > "$d/AGENTS.md"
  printf '# MEMORY\n- [conventions](conventions.md)\n- [current-state](current-state.md)\n- 2026-06 某决策 — [decisions/2026-06-x.md](decisions/2026-06-x.md)\n' > "$d/agent-memory/MEMORY.md"
  printf '# Conventions\n约定。\n' > "$d/agent-memory/conventions.md"
  printf '# Current State\n当前。\n' > "$d/agent-memory/current-state.md"
  printf '# 某决策\n- **状态**: active\n\n## 理由（Why）\n因为。\n' > "$d/agent-memory/decisions/2026-06-x.md"
  printf '# Decisions\n说明。\n' > "$d/agent-memory/decisions/README.md"
}

run() { out=$(bash "$LINT" "$1" 2>&1); rc=$?; }   # sets $out and $rc

# --- Test 1: a clean memory tree passes (exit 0) and says it's healthy ------
d=$(mktemp -d); make_good "$d"
run "$d"
assert_exit     "clean memory passes" 0 "$rc"
assert_contains "clean memory reports healthy" "healthy" "$out"
rm -rf "$d"

# --- Test 2: missing MEMORY.md is an error (exit 1, names the file) ----------
d=$(mktemp -d); make_good "$d"
rm "$d/agent-memory/MEMORY.md"
run "$d"
assert_exit     "missing MEMORY.md errors" 1 "$rc"
assert_contains "report names MEMORY.md" "MEMORY.md" "$out"
rm -rf "$d"

# --- Test 3: missing conventions.md is an error -----------------------------
d=$(mktemp -d); make_good "$d"
rm "$d/agent-memory/conventions.md"
run "$d"
assert_exit     "missing conventions.md errors" 1 "$rc"
assert_contains "report names conventions.md" "conventions.md" "$out"
rm -rf "$d"

# --- Test 4: missing decisions/ directory is an error -----------------------
d=$(mktemp -d); make_good "$d"
rm -rf "$d/agent-memory/decisions"
run "$d"
assert_exit     "missing decisions/ errors" 1 "$rc"
assert_contains "report names decisions" "decisions" "$out"
rm -rf "$d"

# --- Test 5: unfilled <!-- FILL --> in AGENTS.md is an error ----------------
d=$(mktemp -d); make_good "$d"
printf '# AGENTS\n<!-- FILL: one-liner -->\n' > "$d/AGENTS.md"
run "$d"
assert_exit     "AGENTS.md FILL marker errors" 1 "$rc"
assert_contains "report mentions FILL" "FILL" "$out"
rm -rf "$d"

# --- Test 6: a broken link in MEMORY.md is an error -------------------------
d=$(mktemp -d); make_good "$d"
printf '# MEMORY\n- [gone](does-not-exist.md)\n' > "$d/agent-memory/MEMORY.md"
run "$d"
assert_exit     "broken MEMORY.md link errors" 1 "$rc"
assert_contains "report names the broken target" "does-not-exist.md" "$out"
rm -rf "$d"

# --- Test 7: <!-- FILL --> in conventions.md is a warning, not an error -----
d=$(mktemp -d); make_good "$d"
printf '# Conventions\n<!-- FILL: rules -->\n' > "$d/agent-memory/conventions.md"
run "$d"
assert_exit     "conventions.md FILL is warning (exit 0)" 0 "$rc"
assert_contains "report has a WARNINGS section" "WARNING" "$out"
rm -rf "$d"

# --- Test 8: a decision missing its Why section is a warning ----------------
d=$(mktemp -d); make_good "$d"
printf '# 某决策\n- **状态**: active\n' > "$d/agent-memory/decisions/2026-06-x.md"
run "$d"
assert_exit     "decision missing Why is warning (exit 0)" 0 "$rc"
assert_contains "report names the decision file" "2026-06-x.md" "$out"
assert_contains "report has a WARNINGS section" "WARNING" "$out"
rm -rf "$d"

# --- Test 9: a decision with no recognized 状态 is a warning ----------------
d=$(mktemp -d); make_good "$d"
printf '# 某决策\n- **状态**: pending\n\n## 理由（Why）\n因为。\n' > "$d/agent-memory/decisions/2026-06-x.md"
run "$d"
assert_exit     "decision bad status is warning (exit 0)" 0 "$rc"
assert_contains "report has a WARNINGS section" "WARNING" "$out"
rm -rf "$d"

# --- Test 10: a misnamed decision file is info (exit 0) ---------------------
d=$(mktemp -d); make_good "$d"
mv "$d/agent-memory/decisions/2026-06-x.md" "$d/agent-memory/decisions/badname.md"
# keep MEMORY.md link valid by repointing it
printf '# MEMORY\n- [conventions](conventions.md)\n- [current-state](current-state.md)\n' > "$d/agent-memory/MEMORY.md"
run "$d"
assert_exit     "misnamed decision is info (exit 0)" 0 "$rc"
assert_contains "report has an INFO section" "INFO" "$out"
rm -rf "$d"

# --- Test 11: default argument is the current directory ---------------------
d=$(mktemp -d); make_good "$d"
out=$(cd "$d" && bash "$LINT" 2>&1); rc=$?
assert_exit "defaults to current directory" 0 "$rc"
rm -rf "$d"

printf -- '---- %d passed, %d failed ----\n' "$PASS" "$FAIL"
[ "$FAIL" -eq 0 ]
