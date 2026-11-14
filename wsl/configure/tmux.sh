#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

parse_config_args "$@"
if ((SHOW_HELP)); then usage_config "tmux"; exit 0; fi

link_config "$REPO_ROOT/.config/.tmux.conf" "$HOME/.tmux.conf"

if ((BOOTSTRAP)); then
  if have tmux && [[ -x "$HOME/.tmux/plugins/tpm/bin/install_plugins" ]]; then
    session="dotfiles-tpm-$$"
    log_step "Installing tmux plugins through TPM"
    run tmux new-session -d -s "$session"
    run tmux source-file "$HOME/.tmux.conf"
    run "$HOME/.tmux/plugins/tpm/bin/install_plugins"
    run tmux kill-session -t "$session"
  else
    log_warn "tmux or TPM is missing; run wsl/scripts/tmux.sh and wsl/scripts/tpm.sh first"
  fi
fi
