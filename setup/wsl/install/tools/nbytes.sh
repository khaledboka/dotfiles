#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="nbytes"
METHOD="library"

parse_common_args "$@"
if (( SHOW_HELP )); then usage_common "$TOOL"; exit 0; fi
tool_skip "$TOOL" "$METHOD" "byte-handling library used by Node.js; there is no standalone apt package"
