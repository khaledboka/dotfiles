#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

TOOL="gcc"
METHOD="apt"

check_tool() { have gcc; }
version_tool() { gcc --version 2>/dev/null | head -n1; }
install_tool() { apt_install gcc; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
