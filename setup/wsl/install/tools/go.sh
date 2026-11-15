#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="go"
METHOD="official-tarball"

check_tool() { have go; }
version_tool() { go version 2>/dev/null; }
install_tool() {
  (( DRY_RUN )) || ensure_curl
  (( DRY_RUN )) && { log_info "[dry-run] would install the latest Go toolchain"; return 0; }

  apt_install_optional curl xz-utils ca-certificates tar || true
  local version arch url tmp
  version="$(curl -fsSL 'https://go.dev/VERSION?m=text' | head -n1)"
  [[ -n "$version" ]] || die "Could not determine the latest Go version"
  arch="$(arch_go)"
  url="https://go.dev/dl/${version}.linux-${arch}.tar.gz"

  tmp="$(mktemp -d)"
  download "$url" "$tmp/go.tar.gz"
  rm -rf "$LOCAL_OPT/go"
  mkdir -p "$LOCAL_OPT"
  tar -xzf "$tmp/go.tar.gz" -C "$LOCAL_OPT"
  ln -sf "$LOCAL_OPT/go/bin/go" "$LOCAL_BIN/go"
  ln -sf "$LOCAL_OPT/go/bin/gofmt" "$LOCAL_BIN/gofmt"
  rm -rf "$tmp"
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
