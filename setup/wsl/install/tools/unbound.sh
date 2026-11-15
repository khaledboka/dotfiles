#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="unbound"
METHOD="apt"

check_tool() { have unbound; }
version_tool() { unbound -V 2>&1 | head -n1; }
install_tool() {
  local policy=/usr/sbin/policy-rc.d
  local created=0

  if (( ! DRY_RUN )) && [[ ! -e "$policy" ]]; then
    printf '#!/bin/sh\nexit 101\n' | as_root tee "$policy" >/dev/null
    as_root chmod +x "$policy"
    created=1
  fi

  if ! apt_install unbound; then
    (( created )) && as_root rm -f "$policy"
    die "unbound package installation failed"
  fi
  (( created )) && as_root rm -f "$policy"

  if have systemctl; then
    run as_root systemctl disable --now unbound || true
  fi
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
