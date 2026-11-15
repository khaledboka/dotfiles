#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="fx"
METHOD="npm"

check_tool() { have fx; }
version_tool() { fx 2>/dev/null | head -n1; }
install_tool() { npm_global_install fx; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
