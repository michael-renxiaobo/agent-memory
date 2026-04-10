#!/bin/bash
# Capture user corrections to local/developer.local.md
# Designed as a Claude Code PostToolUse hook
#
# Reads the conversation context from stdin (JSON),
# detects correction patterns, and appends to experience log.

LOG_FILE="${CLAUDE_PROJECT_DIR:-.}/agent-memory/agent-memory/local/developer.local.md"

# Skip if log file doesn't exist
[ -f "$LOG_FILE" ] || exit 0

# Read hook input
INPUT=$(cat)

# Check for correction patterns in recent messages
# The hook receives tool call context; we look for common correction signals
if echo "$INPUT" | grep -qiE '"(不要|不对|改用|别这样|应该用|换用|not that|use .* instead|don\'t|改一下)"'; then
  TIMESTAMP=$(date '+%Y-%m-%d %H:%M')
  echo "" >> "$LOG_FILE"
  echo "### [${TIMESTAMP}] 自动捕获的纠正" >> "$LOG_FILE"
  echo "<!-- 由 hooks/capture-decision.sh 自动记录 -->" >> "$LOG_FILE"
  echo "<!-- 请在下次会话中补充完整上下文 -->" >> "$LOG_FILE"
  echo "" >> "$LOG_FILE"
fi

exit 0
