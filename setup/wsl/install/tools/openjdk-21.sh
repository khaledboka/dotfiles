#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="openjdk@21"
METHOD="apt"

check_tool() { dpkg -s openjdk-21-jdk >/dev/null 2>&1; }
version_tool() { dpkg-query -W -f='${Version}' openjdk-21-jdk 2>/dev/null; }
install_tool() { apt_install openjdk-21-jdk; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
