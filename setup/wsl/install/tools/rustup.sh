#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="rustup"
METHOD="official-installer"

check_tool() { have rustup; }
version_tool() { rustup --version 2>/dev/null | head -n1; }
install_tool() {
  (( DRY_RUN )) || ensure_curl
  (( DRY_RUN )) && { log_info "[dry-run] would install rustup"; return 0; }
  apt_install_optional curl ca-certificates || true
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs |
    sh -s -- -y --no-modify-path
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
