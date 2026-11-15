#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="btop"
METHOD="apt"

check_tool() { have btop; }
version_tool() { btop --version 2>/dev/null; }
install_tool() { apt_install btop; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
