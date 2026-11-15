#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="fzf"
METHOD="apt"

check_tool() { have fzf; }
version_tool() { fzf --version 2>/dev/null; }
install_tool() { apt_install fzf; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
