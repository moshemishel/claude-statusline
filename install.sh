#!/bin/zsh
# Claude Statusline Installer
# Copies statusline.sh and patches settings.json without overwriting existing settings.

set -e

CLAUDE_DIR="${HOME}/.claude"
SETTINGS="${CLAUDE_DIR}/settings.json"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Installing claude-statusline..."

# 1. Copy the statusline script
cp "${SCRIPT_DIR}/statusline.sh" "${CLAUDE_DIR}/statusline.sh"
chmod +x "${CLAUDE_DIR}/statusline.sh"
echo "  Copied statusline.sh to ${CLAUDE_DIR}/"

# 2. Patch settings.json (merge, don't overwrite)
if [[ ! -f "$SETTINGS" ]]; then
  # No settings file — create one with just the statusLine key
  cat > "$SETTINGS" <<'EOF'
{
  "statusLine": {
    "type": "command",
    "command": "zsh ~/.claude/statusline.sh"
  }
}
EOF
  echo "  Created ${SETTINGS}"
else
  # Check if statusLine already exists
  if jq -e '.statusLine' "$SETTINGS" > /dev/null 2>&1; then
    echo "  statusLine already exists in settings.json — backing up and replacing it."
    cp "$SETTINGS" "${SETTINGS}.bak"
    echo "  Backup saved to ${SETTINGS}.bak"
  fi
  # Merge statusLine into existing settings
  jq '. + {"statusLine": {"type": "command", "command": "zsh ~/.claude/statusline.sh"}}' "$SETTINGS" > "${SETTINGS}.tmp" \
    && mv "${SETTINGS}.tmp" "$SETTINGS"
  echo "  Patched statusLine into ${SETTINGS}"
fi

echo ""
echo "Done! Restart Claude Code to see your new statusline."
echo "To uninstall: run ./uninstall.sh"
