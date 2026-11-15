#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="maven"
METHOD="apt"

check_tool() { have mvn; }
version_tool() { mvn -version 2>/dev/null | head -n1; }
install_tool() { apt_install maven; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
