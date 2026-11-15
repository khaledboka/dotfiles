#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="tectonic"
METHOD="apt-or-official-installer"

check_tool() { have tectonic; }
version_tool() { tectonic --version 2>/dev/null | head -n1; }
install_tool() {
  (( DRY_RUN )) || ensure_curl
  if apt_available tectonic; then
    apt_install tectonic
    return 0
  fi
  (( DRY_RUN )) && { log_info "[dry-run] would install Tectonic from the official installer"; return 0; }

  local tmp
  tmp="$(mktemp -d)"
  (
    cd "$tmp"
    curl --proto '=https' --tlsv1.2 -fsSL https://drop-sh.fullyjustified.net | sh
  )
  [[ -f "$tmp/tectonic" ]] || die "Tectonic installer did not produce a binary"
  install -m 0755 "$tmp/tectonic" "$LOCAL_BIN/tectonic"
  rm -rf "$tmp"
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
