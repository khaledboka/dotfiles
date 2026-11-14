#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

TOOL="direnv"
METHOD="apt"

check_tool() { have direnv; }
version_tool() { direnv version 2>/dev/null; }
install_tool() { apt_install direnv; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
