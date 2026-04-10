#!/bin/bash
# Capture bug fixes to local/developer.local.md
# Designed as a Claude Code PostToolUse hook
#
# Detects error→fix patterns and logs them.

LOG_FILE="${CLAUDE_PROJECT_DIR:-.}/agent-memory/agent-memory/local/developer.local.md"

[ -f "$LOG_FILE" ] || exit 0

INPUT=$(cat)

# Check for error patterns (tsc errors, build failures, runtime errors)
if echo "$INPUT" | grep -qiE '(error TS|Error:|FAILED|Cannot find|Module not found|Type.*is not assignable)'; then
  TIMESTAMP=$(date '+%Y-%m-%d %H:%M')
  # Extract the error summary (first matching line, truncated)
  ERROR_LINE=$(echo "$INPUT" | grep -oiE '.{0,100}(error TS|Error:|Cannot find|Module not found|Type.*is not assignable).{0,100}' | head -1)

  echo "" >> "$LOG_FILE"
  echo "### [${TIMESTAMP}] 自动捕获的错误" >> "$LOG_FILE"
  echo "<!-- 由 hooks/capture-bugfix.sh 自动记录 -->" >> "$LOG_FILE"
  echo "- 错误: \`${ERROR_LINE}\`" >> "$LOG_FILE"
  echo "- 状态: 待补充修复方案" >> "$LOG_FILE"
  echo "" >> "$LOG_FILE"
fi

exit 0
