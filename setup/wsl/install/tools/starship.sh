#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="starship"
METHOD="official-installer"

check_tool() { have starship; }
version_tool() { starship --version 2>/dev/null | head -n1; }
install_tool() {
  (( DRY_RUN )) || ensure_curl
  (( DRY_RUN )) && { log_info "[dry-run] would install starship"; return 0; }
  ensure_local_dirs
  curl -fsSL https://starship.rs/install.sh | sh -s -- -y --bin-dir "$LOCAL_BIN"
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
