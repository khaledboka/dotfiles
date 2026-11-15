#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="gh"
METHOD="apt-repo"

check_tool() { have gh; }
version_tool() { gh --version 2>/dev/null | head -n1; }
install_tool() {
  (( DRY_RUN )) || ensure_curl
  (( DRY_RUN )) && { log_info "[dry-run] would add the GitHub CLI apt repository"; return 0; }

  apt_install_optional curl ca-certificates gnupg || true
  as_root mkdir -p -m 755 /etc/apt/keyrings
  curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg |
    as_root tee /etc/apt/keyrings/githubcli-archive-keyring.gpg >/dev/null
  as_root chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg
  printf 'deb [arch=%s signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main\n' \
    "$(dpkg --print-architecture)" |
    as_root tee /etc/apt/sources.list.d/github-cli.list >/dev/null
  as_root env DEBIAN_FRONTEND=noninteractive apt-get update -qq
  apt_install gh
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
