#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="merve"
METHOD="library"

parse_common_args "$@"
if (( SHOW_HELP )); then usage_common "$TOOL"; exit 0; fi
tool_skip "$TOOL" "$METHOD" "C++ lexer library used by Node.js; Node.js provides it and there is no standalone apt package"
