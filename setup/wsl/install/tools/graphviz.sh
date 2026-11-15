#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="graphviz"
METHOD="apt"

check_tool() { have dot; }
version_tool() { dot -V 2>&1 | head -n1; }
install_tool() { apt_install graphviz; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
