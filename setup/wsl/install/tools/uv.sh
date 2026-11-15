#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="uv"
METHOD="official-installer"

check_tool() { have uv; }
version_tool() { uv --version 2>/dev/null | head -n1; }
install_tool() {
  (( DRY_RUN )) || ensure_curl
  (( DRY_RUN )) && { log_info "[dry-run] would install uv"; return 0; }
  ensure_local_dirs
  curl -LsSf https://astral.sh/uv/install.sh |
    env UV_INSTALL_DIR="$LOCAL_BIN" UV_NO_MODIFY_PATH=1 sh
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
