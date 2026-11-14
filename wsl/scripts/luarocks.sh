#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

TOOL="luarocks"
METHOD="apt"

check_tool() { have luarocks; }
version_tool() { luarocks --version 2>/dev/null | head -n1; }
install_tool() { apt_install luarocks; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
