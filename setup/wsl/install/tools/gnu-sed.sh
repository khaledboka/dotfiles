#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="gnu-sed"
METHOD="apt"

check_tool() { have sed && sed --version 2>/dev/null | grep -q GNU; }
version_tool() { sed --version 2>/dev/null | head -n1; }
install_tool() { apt_install sed; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
