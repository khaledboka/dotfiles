#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="ruby-build"
METHOD="apt"

check_tool() { have ruby-build; }
version_tool() { ruby-build --version 2>/dev/null | head -n1; }
install_tool() { apt_install ruby-build; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
