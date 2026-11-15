#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="htop"
METHOD="apt"

check_tool() { have htop; }
version_tool() { htop --version 2>/dev/null | head -n1; }
install_tool() { apt_install htop; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
