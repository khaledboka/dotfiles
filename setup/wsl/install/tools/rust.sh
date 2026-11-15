#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="rust"
METHOD="rustup"

check_tool() { have rustc && have cargo; }
version_tool() { rustc --version 2>/dev/null; }
install_tool() {
  if ! have rustup; then
    bash "$SCRIPTS_DIR/rustup.sh"
  fi
  run rustup default stable
  run rustup component add rustfmt clippy
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
