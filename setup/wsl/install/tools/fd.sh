#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="fd"
METHOD="apt"

check_tool() { have fd; }
version_tool() { fd --version 2>/dev/null; }
install_tool() {
  apt_install fd-find
  if ! have fd && have fdfind; then
    link_local_bin "$(command -v fdfind)" fd
  fi
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
