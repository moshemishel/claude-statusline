# Claude Statusline — Agent Installation Instructions

You are installing a custom statusline for Claude Code. Follow these steps exactly.

## Steps

1. Copy `statusline.sh` from this repo to `~/.claude/statusline.sh`
2. Make it executable: `chmod +x ~/.claude/statusline.sh`
3. Read the user's existing `~/.claude/settings.json`
4. **Merge** (do NOT overwrite) the following key into that JSON:

```json
"statusLine": {
  "type": "command",
  "command": "zsh ~/.claude/statusline.sh"
}
```

5. If `statusLine` already exists in the user's settings, replace only that key and warn the user that the previous statusLine config was replaced.
6. Preserve ALL other existing keys in `settings.json` (plugins, effortLevel, etc.)
7. Tell the user to restart Claude Code.

## Requirements check

Before installing, verify:
- `zsh` is available: `which zsh`
- `jq` is available: `which jq`
- `~/.claude/` directory exists

If any requirement is missing, tell the user what to install and do NOT proceed.

## Uninstall

If the user asks to uninstall:
1. Remove `~/.claude/statusline.sh`
2. Remove the `statusLine` key from `~/.claude/settings.json` (keep all other keys)
