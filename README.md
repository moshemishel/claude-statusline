# Claude Statusline

A Powerlevel10k-inspired statusline for [Claude Code](https://claude.ai/code) with pastel colors, powerline segments, and live git status.

![screenshot](screenshot.png)

## What it shows

| Segment | Color | Info |
|---------|-------|------|
| Project dir | Dark purple | Current directory name |
| Git branch | Lavender | Branch + p10k-style status (⇡ahead ⇣behind +staged !modified ?untracked) |
| Model | Peach | Active Claude model |
| Duration | Olive | Session time in minutes |
| Context | Pink | Context window usage % |

## Requirements

- **macOS / Linux** with `zsh` installed
- **[Nerd Font v3](https://www.nerdfonts.com/)** — for powerline arrows and icons
- **`jq`** — for parsing Claude Code's JSON data
- **Claude Code** — the Anthropic CLI

## Install

### Option 1: Let Claude Code install it for you

Open Claude Code in any project and paste:

> Install the statusline from `~/Documents/claude-statusline` (or wherever you cloned this repo). Read the CLAUDE.md file in that repo for instructions.

### Option 2: Run the install script

```bash
git clone https://github.com/YOUR_USERNAME/claude-statusline.git
cd claude-statusline
chmod +x install.sh && ./install.sh
```

### Option 3: Manual

1. Copy `statusline.sh` to `~/.claude/statusline.sh`
2. Make it executable: `chmod +x ~/.claude/statusline.sh`
3. Add this to your `~/.claude/settings.json` (merge with existing settings):

```json
{
  "statusLine": {
    "type": "command",
    "command": "zsh ~/.claude/statusline.sh"
  }
}
```

4. Restart Claude Code.

## Uninstall

```bash
./uninstall.sh
```

Or manually: remove `~/.claude/statusline.sh` and delete the `"statusLine"` key from `~/.claude/settings.json`.

## How it works

Claude Code sends a JSON object to the statusline command via **stdin** on every render cycle. The script parses it with `jq` and combines it with live `git` commands to produce a single line of ANSI-colored output.

Available JSON fields from Claude Code:

| Field | Description |
|-------|-------------|
| `workspace.current_dir` | Current working directory |
| `model.display_name` | Active model name |
| `cost.total_duration_ms` | Session wall-clock time |
| `context_window.used_percentage` | Context window usage |

## Customization

Edit `statusline.sh` — all colors are defined as RGB values in the "Color palette" section. The palette uses two groups:

- **Group 1 (Lavender)** — project and git info
- **Group 2 (Peach)** — Claude session info

Adjust the RGB values to match your terminal theme.

## License

MIT
