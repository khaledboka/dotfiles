#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

TOOL="watchman"
METHOD="apt"

parse_common_args "$@"
if (( SHOW_HELP )); then usage_common "$TOOL"; exit 0; fi

if apt_install_optional watchman; then
  tool_installed "$TOOL" "$METHOD" "$(dpkg-query -W -f='${Version}' watchman 2>/dev/null || true)"
else
  tool_skip "$TOOL" "$METHOD" \
    "no watchman package in the Ubuntu repositories; build it from source if you need React Native/Metro"
fi
