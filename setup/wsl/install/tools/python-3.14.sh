#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="python@3.14"
METHOD="apt"

check_tool() { have python3.14; }
version_tool() { python3.14 --version 2>&1 | head -n1; }
install_tool() {
  (( DRY_RUN )) && { log_info "[dry-run] would install Python 3.14 via apt or uv"; return 0; }

  if apt_available python3.14; then
    apt_install python3.14
    apt_install_optional python3.14-venv python3.14-dev || true
    return 0
  fi

  if have uv; then
    run uv python install 3.14
    local python_path
    python_path="$(uv python find 3.14 2>/dev/null || true)"
    [[ -n "$python_path" ]] || die "uv could not locate Python 3.14"
    link_local_bin "$python_path" python3.14
    return 0
  fi

  die "python3.14 is not available in apt; run setup/wsl/install/tools/uv.sh first"
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
