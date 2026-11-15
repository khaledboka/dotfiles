#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="gts"
METHOD="npm"

check_tool() { have gts; }
version_tool() { gts --version 2>/dev/null | head -n1; }
install_tool() { npm_global_install gts; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
