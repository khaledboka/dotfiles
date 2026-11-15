#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="poppler"
METHOD="apt"

check_tool() { have pdftotext; }
version_tool() { pdftotext -v 2>&1 | head -n1; }
install_tool() { apt_install poppler-utils; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
