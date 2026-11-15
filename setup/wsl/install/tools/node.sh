#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="node"
METHOD="official-tarball"

check_tool() { have node && have npm; }
version_tool() { node --version 2>/dev/null; }
install_tool() {
  (( DRY_RUN )) || ensure_curl
  (( DRY_RUN )) && { log_info "[dry-run] would install the latest Node.js 26 toolchain"; return 0; }

  apt_install_optional curl xz-utils ca-certificates tar || true
  local version arch url tmp dir
  version="$(curl -fsSL https://nodejs.org/dist/index.json | python3 -c '
import json
import sys
data = json.load(sys.stdin)
print(next((item["version"] for item in data if item["version"].startswith("v26.")), data[0]["version"]))
')"
  arch="$(arch_node)"
  url="https://nodejs.org/dist/${version}/node-${version}-linux-${arch}.tar.xz"

  tmp="$(mktemp -d)"
  download "$url" "$tmp/node.tar.xz"
  rm -rf "$LOCAL_OPT/node" "$LOCAL_OPT/node-${version}-linux-${arch}"
  mkdir -p "$LOCAL_OPT"
  tar -xJf "$tmp/node.tar.xz" -C "$LOCAL_OPT"
  dir="$LOCAL_OPT/node-${version}-linux-${arch}"
  [[ -d "$dir" ]] || die "Unexpected Node.js archive layout"
  mv "$dir" "$LOCAL_OPT/node"
  ln -sf "$LOCAL_OPT/node/bin/node" "$LOCAL_BIN/node"
  ln -sf "$LOCAL_OPT/node/bin/npm" "$LOCAL_BIN/npm"
  ln -sf "$LOCAL_OPT/node/bin/npx" "$LOCAL_BIN/npx"
  ln -sf "$LOCAL_OPT/node/bin/corepack" "$LOCAL_BIN/corepack"
  rm -rf "$tmp"
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
