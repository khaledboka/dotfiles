#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="golangci-lint"
METHOD="official-installer"

check_tool() { have golangci-lint; }
version_tool() { golangci-lint --version 2>/dev/null | head -n1; }
install_tool() {
  (( DRY_RUN )) || ensure_curl
  (( DRY_RUN )) && { log_info "[dry-run] would install golangci-lint"; return 0; }
  ensure_local_dirs
  curl -sSfL https://raw.githubusercontent.com/golangci/golangci-lint/master/install.sh |
    sh -s -- -b "$LOCAL_BIN"
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
