#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="poppler-qt5"
METHOD="apt"

parse_common_args "$@"
if (( SHOW_HELP )); then usage_common "$TOOL"; exit 0; fi

if apt_install_optional libpoppler-qt5-1t64 libpoppler-qt5-1 poppler-qt5; then
  version="$(
    dpkg-query -W -f='${Version}' libpoppler-qt5-1t64 2>/dev/null ||
      dpkg-query -W -f='${Version}' libpoppler-qt5-1 2>/dev/null ||
      dpkg-query -W -f='${Version}' poppler-qt5 2>/dev/null ||
      true
  )"
  tool_installed "$TOOL" "$METHOD" "$version"
else
  tool_skip "$TOOL" "$METHOD" "no poppler Qt5 package available in this Ubuntu release"
fi
