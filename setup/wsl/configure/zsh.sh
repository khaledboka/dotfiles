#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

parse_config_args "$@"
if ((SHOW_HELP)); then usage_config "zsh"; exit 0; fi

require_installed zsh zsh.sh
require_installed git git.sh

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  log_step "Installing oh-my-zsh"
  run git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
else
  log_skip "oh-my-zsh already exists"
fi

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]]; then
  log_step "Installing zsh-autosuggestions"
  run mkdir -p "$ZSH_CUSTOM/plugins"
  run git clone --depth 1 https://github.com/zsh-users/zsh-autosuggestions.git \
    "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
else
  log_skip "zsh-autosuggestions already exists"
fi

copy_config "$REPO_ROOT/.config/shell/wsl/zshrc" "$HOME/.zshrc"
ensure_secrets_file "$HOME/.config/dotfiles/secrets.zsh" \
  "# Local zsh secrets. This file is not tracked in git and is mode 600."

if ((SET_DEFAULT)); then
  if ((DRY_RUN)); then
    log_info "[dry-run] would set zsh as the login shell"
  else
    log_step "Setting zsh as the login shell"
    run chsh -s "$(command -v zsh)"
  fi
else
  log_info "zsh profile installed but not the default shell; run: chsh -s $(command -v zsh 2>/dev/null || echo /usr/bin/zsh)"
fi
