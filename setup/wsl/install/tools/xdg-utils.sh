#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="xdg-utils"
METHOD="apt"

check_tool() { have xdg-open; }
version_tool() { dpkg-query -W -f='${Version}' xdg-utils 2>/dev/null; }
install_tool() { apt_install xdg-utils; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
