#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="win32yank"
METHOD="github-release"

check_tool() { [[ -f "$LOCAL_BIN/win32yank.exe" ]]; }
version_tool() { echo "0.1.1"; }
install_tool() {
  case "$(arch_github)" in
    x86_64) install_github_binary equalsraf/win32yank 'win32yank-x64\.zip$' win32yank.exe ;;
    arm64)
      log_warn "win32yank has no ARM64 build; installing the x64 Windows binary (Windows emulation)"
      install_github_binary equalsraf/win32yank 'win32yank-x64\.zip$' win32yank.exe
      ;;
  esac
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
