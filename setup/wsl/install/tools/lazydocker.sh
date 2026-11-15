#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="lazydocker"
METHOD="github-release"

check_tool() { have lazydocker; }
version_tool() { lazydocker --version 2>/dev/null | head -n1; }
install_tool() {
  local regex
  case "$(arch_github)" in
    x86_64) regex='lazydocker_.*_Linux_x86_64\.tar\.gz$' ;;
    arm64)  regex='lazydocker_.*_Linux_arm64\.tar\.gz$' ;;
  esac
  install_github_binary jesseduffield/lazydocker "$regex" lazydocker
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
