#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

TOOL="viu"
METHOD="cargo"

check_tool() { have viu; }
version_tool() { viu --version 2>/dev/null | head -n1; }
install_tool() { cargo_install viu; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
