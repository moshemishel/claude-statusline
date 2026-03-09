#!/bin/zsh
# Claude Statusline Uninstaller
# Removes statusLine from settings.json and deletes the script.

set -e

CLAUDE_DIR="${HOME}/.claude"
SETTINGS="${CLAUDE_DIR}/settings.json"

echo "Uninstalling claude-statusline..."

# 1. Remove the script
if [[ -f "${CLAUDE_DIR}/statusline.sh" ]]; then
  rm "${CLAUDE_DIR}/statusline.sh"
  echo "  Removed ${CLAUDE_DIR}/statusline.sh"
fi

# 2. Remove statusLine key from settings (keep everything else)
if [[ -f "$SETTINGS" ]] && jq -e '.statusLine' "$SETTINGS" > /dev/null 2>&1; then
  jq 'del(.statusLine)' "$SETTINGS" > "${SETTINGS}.tmp" \
    && mv "${SETTINGS}.tmp" "$SETTINGS"
  echo "  Removed statusLine from ${SETTINGS}"
fi

# 3. Restore backup if exists
if [[ -f "${SETTINGS}.bak" ]]; then
  echo "  Backup available at ${SETTINGS}.bak (not auto-restored)"
fi

echo ""
echo "Done! Restart Claude Code to apply."
