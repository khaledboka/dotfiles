#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=../lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)/lib.sh"

TOOL="neovim"
METHOD="github-release"

check_tool() { have nvim; }
version_tool() { nvim --version 2>/dev/null | head -n1; }
install_tool() {
  local arch tmp url
  (( DRY_RUN )) && { log_info "[dry-run] would install Neovim from GitHub"; return 0; }

  apt_install_optional ripgrep fd-find build-essential unzip ca-certificates curl || true
  arch="$(arch_github)"
  url="$(github_asset_url neovim/neovim "nvim-linux-${arch}\.tar\.gz$")" ||
    die "Could not find a Neovim release for ${arch}"

  tmp="$(mktemp -d)"
  download "$url" "$tmp/nvim.tar.gz"
  rm -rf "$LOCAL_OPT/nvim" "$LOCAL_OPT/nvim-linux-${arch}"
  mkdir -p "$LOCAL_OPT"
  tar -xzf "$tmp/nvim.tar.gz" -C "$LOCAL_OPT"
  mv "$LOCAL_OPT/nvim-linux-${arch}" "$LOCAL_OPT/nvim"
  ln -sf "$LOCAL_OPT/nvim/bin/nvim" "$LOCAL_BIN/nvim"
  rm -rf "$tmp"
}

tool_main "$TOOL" "$METHOD" check_tool install_tool version_tool "$@"
