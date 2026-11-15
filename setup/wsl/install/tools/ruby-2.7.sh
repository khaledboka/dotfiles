#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="ruby@2.7"
METHOD="rbenv"

check_tool() {
  have rbenv && rbenv versions --bare 2>/dev/null | grep -qx '2.7.8'
}
version_tool() { rbenv versions --bare 2>/dev/null | grep -m1 '^2.7.8$' || true; }
install_tool() {
  if ! have rbenv; then
    bash "$SCRIPTS_DIR/rbenv.sh"
  fi
  if ! have ruby-build; then
    bash "$SCRIPTS_DIR/ruby-build.sh"
  fi
  apt_install_optional libssl-dev zlib1g-dev libreadline-dev libyaml-dev \
    libsqlite3-dev libffi-dev libgdbm-dev libncurses-dev || true
  run rbenv install -s 2.7.8
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
