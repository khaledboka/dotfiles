#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

TOOL="gnupg"
METHOD="apt"

check_tool() { have gpg; }
version_tool() { gpg --version 2>/dev/null | head -n1; }
install_tool() { apt_install gnupg; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
