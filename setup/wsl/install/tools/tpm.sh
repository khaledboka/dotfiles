#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="tpm"
METHOD="git-source"

check_tool() { [[ -d "$HOME/.tmux/plugins/tpm/.git" ]]; }
version_tool() { git -C "$HOME/.tmux/plugins/tpm" rev-parse --short HEAD 2>/dev/null; }
install_tool() {
  (( DRY_RUN )) && { log_info "[dry-run] would clone TPM"; return 0; }
  require_cmd git
  mkdir -p "$HOME/.tmux/plugins"
  if [[ -d "$HOME/.tmux/plugins/tpm/.git" ]]; then
    git -C "$HOME/.tmux/plugins/tpm" pull --ff-only
  else
    rm -rf "$HOME/.tmux/plugins/tpm"
    git clone --depth 1 https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
  fi
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
