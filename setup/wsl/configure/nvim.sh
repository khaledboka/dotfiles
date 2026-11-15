#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

parse_config_args "$@"
if ((SHOW_HELP)); then usage_config "Neovim"; exit 0; fi

apply_config_dir "nvim" "$HOME/.config/nvim"

if ((BOOTSTRAP)); then
  if have nvim; then
    log_step "Syncing LazyVim plugins headlessly"
    run nvim --headless "+Lazy! sync" +qa
  else
    log_warn "nvim is not installed; run setup/wsl/install/tools/neovim.sh first"
  fi
fi
