#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="croc"
METHOD="github-release"

check_tool() { have croc; }
version_tool() { croc --version 2>/dev/null | head -n1; }
install_tool() {
  local regex
  case "$(arch_github)" in
    x86_64) regex='croc_.*_Linux-64bit\.tar\.gz$' ;;
    arm64)  regex='croc_.*_Linux-ARM64\.tar\.gz$' ;;
  esac
  install_github_binary schollz/croc "$regex" croc
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
