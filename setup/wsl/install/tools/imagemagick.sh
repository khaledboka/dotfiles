#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="imagemagick"
METHOD="apt"

check_tool() { have magick || have convert; }
version_tool() {
  if have magick; then magick -version 2>/dev/null | head -n1; else convert -version 2>/dev/null | head -n1; fi
}
install_tool() { apt_install imagemagick; }

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
