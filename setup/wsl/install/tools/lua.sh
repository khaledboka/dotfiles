#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="lua"
METHOD="apt"

check_tool() { have lua; }
version_tool() { lua -v 2>&1 | head -n1; }
install_tool() {
  if ! apt_install_first_available lua5.5 lua5.4 lua5.3; then
    die "No Lua package found (tried lua5.5, lua5.4, lua5.3)"
  fi
  local candidate
  for candidate in lua5.5 lua5.4 lua5.3; do
    if have "$candidate"; then
      link_local_bin "$(command -v "$candidate")" lua
      return 0
    fi
  done
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
