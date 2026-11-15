#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="mermaid-cli"
METHOD="npm"

check_tool() { have mmdc; }
version_tool() { mmdc --version 2>/dev/null | head -n1; }
install_tool() { npm_global_install @mermaid-js/mermaid-cli; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
