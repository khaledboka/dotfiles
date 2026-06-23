#!/usr/bin/env bash
# Lazygit custom command: diff file at selected commit vs HEAD
# Opens nvim side-by-side in a tmux floating popup
# Usage: lazygit-diff <commit-hash> <file-path>
FILENAME=$(basename "$2")
EXT=""
if [[ "$FILENAME" =~ \.([a-zA-Z0-9]+)$ ]]; then
    EXT=".${BASH_REMATCH[1]}"
fi
LEFT_FILE=$(mktemp /tmp/lazygit-diff-XXXXXX)
RIGHT_FILE=$(mktemp /tmp/lazygit-diff-XXXXXX)
if [[ -n "$EXT" ]]; then
    mv "$LEFT_FILE" "${LEFT_FILE}${EXT}"
    LEFT_FILE="${LEFT_FILE}${EXT}"
    mv "$RIGHT_FILE" "${RIGHT_FILE}${EXT}"
    RIGHT_FILE="${RIGHT_FILE}${EXT}"
fi
git show "$1":"$2" > "$LEFT_FILE" 2>/dev/null
git show HEAD:"$2" > "$RIGHT_FILE" 2>/dev/null
tmux display-popup -w 80% -h 80% -E "nvim -u ~/.config/nvim/minimum.init.lua -d \"$LEFT_FILE\" \"$RIGHT_FILE\""
rm -f "$LEFT_FILE" "$RIGHT_FILE"
