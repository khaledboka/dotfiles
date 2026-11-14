#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

TOOL="luajit"
METHOD="apt"

check_tool() { have luajit; }
version_tool() { luajit -v 2>&1 | head -n1; }
install_tool() { apt_install luajit; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
