#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="gitmux"
METHOD="github-release"

check_tool() { have gitmux; }
version_tool() { gitmux -V 2>/dev/null | head -n1; }
install_tool() {
  local regex
  case "$(arch_github)" in
    x86_64) regex='gitmux_.*_linux_amd64\.tar\.gz$' ;;
    arm64)  regex='gitmux_.*_linux_arm64\.tar\.gz$' ;;
  esac
  install_github_binary arl/gitmux "$regex" gitmux
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
