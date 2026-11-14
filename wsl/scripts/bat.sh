#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

TOOL="bat"
METHOD="apt"

check_tool() { have bat; }
version_tool() { bat --version 2>/dev/null | head -n1; }
install_tool() {
  apt_install bat
  if ! have bat && have batcat; then
    link_local_bin "$(command -v batcat)" bat
  fi
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
