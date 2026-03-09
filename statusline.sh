#!/bin/zsh

BRANCH=$(git branch --show-current 2>/dev/null || echo "n/a")
read -r DATA

DIR=$(echo "$DATA" | jq -r '.workspace.current_dir | split("/") | last')
MODEL=$(echo "$DATA" | jq -r '.model.display_name')
DUR=$(echo "$DATA" | jq -r '((.cost.total_duration_ms // 0) / 60000 | floor)')
CTX=$(echo "$DATA" | jq -r '(.context_window.used_percentage // 0)')

# ── Git status (p10k-style compact) ──
GIT=""
A=$(git rev-list --count @{upstream}..HEAD 2>/dev/null || echo 0)
B=$(git rev-list --count HEAD..@{upstream} 2>/dev/null || echo 0)
S=$(git diff --cached --name-only 2>/dev/null | wc -l | tr -d ' ')
M=$(git diff --name-only 2>/dev/null | wc -l | tr -d ' ')
U=$(git ls-files --others --exclude-standard 2>/dev/null | wc -l | tr -d ' ')
[[ "$A" -gt 0 ]] && GIT+="⇡${A}"
[[ "$B" -gt 0 ]] && GIT+="⇣${B}"
[[ "$S" -gt 0 ]] && GIT+="+${S}"
[[ "$M" -gt 0 ]] && GIT+="!${M}"
[[ "$U" -gt 0 ]] && GIT+="?${U}"
[[ -n "$GIT" ]] && GIT=" ${GIT}"

# ── Nerd Font icons (requires Nerd Font v3) ──
ICON_DIR=$'\ue5ff'
ICON_GIT=$'\ue725'
PL=$'\ue0b0'
E=$'\e'
R="${E}[0m"

# ── Color palette: Dark → Lavender → Peach gradient ──
# Group 1: Project + Git (dark cap + lavender)
DARK_BG="${E}[48;2;58;52;72m"
DARK_FG="${E}[38;2;58;52;72m"
DARK_TXT="${E}[38;2;178;170;214m"

LAV_BG="${E}[48;2;178;170;214m"
LAV_FG="${E}[38;2;178;170;214m"
LAV_TXT="${E}[38;2;55;48;68m"

# Group 2: Claude info (peach → olive → pink, smooth gradient)
PCH_BG="${E}[48;2;230;210;186m"
PCH_FG="${E}[38;2;230;210;186m"
PCH_TXT="${E}[38;2;72;58;48m"

PCH_MID_BG="${E}[48;2;224;200;177m"
PCH_MID_FG="${E}[38;2;224;200;177m"

PCH2_BG="${E}[48;2;218;190;168m"
PCH2_FG="${E}[38;2;218;190;168m"

PCH3_BG="${E}[48;2;226;196;196m"
PCH3_FG="${E}[38;2;226;196;196m"

# ── Render ──
printf '%s' \
  "${DARK_BG}${DARK_TXT} ${ICON_DIR} ${DIR} ${R}" \
  "${LAV_BG}${DARK_FG}${PL}${LAV_TXT} ${ICON_GIT} ${BRANCH}${GIT} " \
  "${PCH_BG}${LAV_FG}${PL}${PCH_TXT} 󰚩 ${MODEL} ${PCH_MID_BG}${PCH_FG}${PL}${PCH2_BG}${PCH_MID_FG}${PL}${PCH_TXT} 󱎫 ${DUR}m ${PCH3_BG}${PCH2_FG}${PL}${PCH_TXT} 󰧠 ${CTX}% " \
  "${R}${PCH3_FG}${PL}${R}"
