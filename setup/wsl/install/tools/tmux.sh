#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="tmux"
METHOD="apt"

check_tool() { have tmux; }
version_tool() { tmux -V 2>/dev/null; }
install_tool() { apt_install tmux bc xdg-utils; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
