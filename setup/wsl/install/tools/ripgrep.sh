#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="ripgrep"
METHOD="apt"

check_tool() { have rg; }
version_tool() { rg --version 2>/dev/null | head -n1; }
install_tool() { apt_install ripgrep; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
