#!/usr/bin/env bash
# Scaffold agent-memory into the current project directory.
#
# Run from the target project's root:
#   bash /path/to/agent-memory-plugin/create-agent-memory.sh
#
# The script reads canonical templates from the plugin's templates/ directory
# and copies them into ./AGENTS.md, ./.cursorrules, ./GEMINI.md, ./CLAUDE.md,
# and ./agent-memory/. It refuses to overwrite existing files.

set -euo pipefail

# Plugin source = the directory this script lives in; templates live under templates/
SRC="$(cd "$(dirname "$0")" && pwd)"
TPL="$SRC/templates"
DST="$(pwd)"

if [ "$SRC" = "$DST" ]; then
  echo "Refusing to run inside the plugin source. cd to your target project first." >&2
  exit 1
fi

if [ -d "$DST/agent-memory" ]; then
  echo "agent-memory/ already exists in $DST. Aborting." >&2
  echo "Hint: run /agent-memory-audit instead, or delete the existing directory if you want to re-init." >&2
  exit 1
fi

echo "Scaffolding agent-memory into $DST ..."

# Project-root entry files (refuse to overwrite)
for f in AGENTS.md .cursorrules GEMINI.md CLAUDE.md; do
  if [ -e "$DST/$f" ]; then
    echo "  skip  $f (already exists)"
  else
    cp "$TPL/$f" "$DST/$f"
    echo "  add   $f"
  fi
done

# Template directory
cp -R "$TPL/agent-memory" "$DST/agent-memory"
echo "  add   agent-memory/"

# Ensure local/ exists but is empty (it ships with a sample developer.local.md)
# Keep the sample as the starting point — user can clear it if they want.

# Wire .gitignore (append, dedup)
GITIGNORE="$DST/.gitignore"
LINE="agent-memory/local/"
if [ -f "$GITIGNORE" ] && grep -qxF "$LINE" "$GITIGNORE"; then
  echo "  ok    .gitignore already excludes agent-memory/local/"
else
  printf '\n# Per-developer experience log (agent-memory plugin)\n%s\n' "$LINE" >> "$GITIGNORE"
  echo "  add   .gitignore +=  $LINE"
fi

echo ""
echo "Done."
echo ""
echo "Next steps:"
echo "  1. Fill in AGENTS.md (project one-liner, key conventions, commands)"
echo "  2. Fill in agent-memory/conventions.md (project-specific rules tools can't enforce)"
echo "  3. Fill in agent-memory/current-state.md (milestone, blocker, next step)"
echo "  4. When you make a key technical decision, add a file under agent-memory/decisions/"
echo ""
echo "Optional: enable semantic Stop hook — see $SRC/hooks/README.md"
