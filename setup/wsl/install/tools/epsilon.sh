#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="epsilon"
METHOD="apt"

parse_common_args "$@"
if (( SHOW_HELP )); then usage_common "$TOOL"; exit 0; fi

if apt_available epsilon; then
  apt_install epsilon
  tool_installed "$TOOL" "$METHOD" "$(dpkg-query -W -f='${Version}' epsilon 2>/dev/null || true)"
else
  tool_skip "$TOOL" "$METHOD" \
    "legacy wavelet image compressor; no Ubuntu package and not required by the selected toolchain"
fi
