#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

parse_config_args "$@"
if ((SHOW_HELP)); then usage_config "bash"; exit 0; fi

link_config "$REPO_ROOT/.config/shell/wsl/bashrc" "$HOME/.config/dotfiles/bashrc"
append_managed_block "$HOME/.bashrc" "$HOME/.config/dotfiles/bashrc"
ensure_secrets_file "$HOME/.config/dotfiles/secrets.bash" \
  "# Local bash secrets. This file is not tracked in git and is mode 600."
