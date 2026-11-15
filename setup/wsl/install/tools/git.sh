#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="git"
METHOD="apt"

check_tool() { have git; }
version_tool() { git --version 2>/dev/null | head -n1; }
install_tool() { apt_install git; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
