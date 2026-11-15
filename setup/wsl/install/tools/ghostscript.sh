#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="ghostscript"
METHOD="apt"

check_tool() { have gs; }
version_tool() { gs --version 2>/dev/null; }
install_tool() { apt_install ghostscript; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
