#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="wd"
METHOD="git-source"

check_tool() { [[ -f "$LOCAL_SHARE/wd/wd.sh" ]]; }
version_tool() {
  sed -n 's/^readonly WD_VERSION=//p' "$LOCAL_SHARE/wd/wd.sh" 2>/dev/null | head -n1
}
install_tool() {
  (( DRY_RUN )) && { log_info "[dry-run] would clone wd into $LOCAL_SHARE/wd"; return 0; }
  if ! have zsh; then
    apt_install zsh
  fi
  ensure_local_dirs
  if [[ -d "$LOCAL_SHARE/wd/.git" ]]; then
    git -C "$LOCAL_SHARE/wd" pull --ff-only
  else
    rm -rf "$LOCAL_SHARE/wd"
    git clone --depth 1 https://github.com/mfaerevaag/wd.git "$LOCAL_SHARE/wd"
  fi
  ln -sf "$LOCAL_SHARE/wd/wd.sh" "$LOCAL_BIN/wd"
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
