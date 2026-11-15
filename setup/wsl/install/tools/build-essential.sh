#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="build-essential"
METHOD="apt"

check_tool() { dpkg -s build-essential >/dev/null 2>&1; }
version_tool() { dpkg-query -W -f='${Version}' build-essential 2>/dev/null; }
install_tool() { apt_install build-essential; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
