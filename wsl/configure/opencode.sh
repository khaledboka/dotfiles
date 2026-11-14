#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

parse_config_args "$@"
if ((SHOW_HELP)); then usage_config "OpenCode"; exit 0; fi

link_config "$REPO_ROOT/.config/opencode" "$HOME/.config/opencode"
