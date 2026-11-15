#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="git-delta"
METHOD="apt"

check_tool() { have delta; }
version_tool() { delta --version 2>/dev/null | head -n1; }
install_tool() { apt_install git-delta; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
