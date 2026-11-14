#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

TOOL="tmux"
METHOD="apt"

check_tool() { have tmux; }
version_tool() { tmux -V 2>/dev/null; }
install_tool() { apt_install tmux bc; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
