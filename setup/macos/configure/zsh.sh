#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

parse_config_args "$@"
if ((SHOW_HELP)); then usage_config "zsh"; exit 0; fi

if [[ "$(uname -s)" != Darwin ]]; then
  log_warn "this profile targets macOS; current host is $(uname -s)"
fi

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  log_warn "~/.oh-my-zsh not found; install Oh My Zsh before starting zsh"
fi

copy_config "$REPO_ROOT/.config/shell/macos/zshrc" "$HOME/.zshrc"
