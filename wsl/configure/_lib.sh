#!/usr/bin/env bash
# Shared helpers for the manual WSL configuration scripts.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../scripts" && pwd)/_lib.sh"

CONFIG_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_FILES="$CONFIG_DIR/files"

BOOTSTRAP="${DOTFILES_BOOTSTRAP:-0}"
SET_DEFAULT=0
export BOOTSTRAP SET_DEFAULT

usage_config() {
  local tool="$1"
  cat >&2 <<EOF
Usage: $0 [--force] [--dry-run] [--bootstrap] [--set-default] [--help]

Apply the WSL configuration for $tool.

  -f, --force        replace an existing config/link
      --dry-run      show what would happen without changing anything
      --bootstrap    also bootstrap plugin data when supported (nvim/tmux)
      --set-default  set zsh as the login shell (zsh only)
  -h, --help         show this help
EOF
}

parse_config_args() {
  while (($#)); do
    case "$1" in
      -f|--force) FORCE=1 ;;
      --dry-run) DRY_RUN=1 ;;
      --bootstrap) BOOTSTRAP=1 ;;
      --set-default) SET_DEFAULT=1 ;;
      -h|--help) SHOW_HELP=1 ;;
      *) die "Unknown option: $1 (try --help)" ;;
    esac
    shift
  done
  export FORCE DRY_RUN BOOTSTRAP SET_DEFAULT
}

require_installed() {
  local command="$1" script="$2"
  if ((DRY_RUN)); then
    log_info "[dry-run] would require $command (wsl/scripts/$script)"
    return 0
  fi
  have "$command" || die "$command is not installed; run wsl/scripts/$script first"
}

backup_path() {
  local path="$1" stamp backup
  stamp="$(date +%Y%m%d-%H%M%S)"
  backup="${path}.bak.${stamp}"
  if ((DRY_RUN)); then
    log_info "[dry-run] would back up $path -> $backup"
    return 0
  fi
  mv "$path" "$backup"
  log_warn "Backed up $path -> $backup"
}

link_config() {
  local source="$1" target="$2"

  [[ -e "$source" ]] || die "Config source does not exist: $source"

  if ((DRY_RUN)); then
    log_info "[dry-run] would link $target -> $source"
    return 0
  fi

  if [[ -L "$target" ]] && [[ "$(readlink -f "$target" 2>/dev/null || true)" == "$(readlink -f "$source")" ]]; then
    log_skip "$target already points to $source"
    return 0
  fi

  if [[ -e "$target" || -L "$target" ]]; then
    if ((FORCE == 0)); then
      log_skip "$target exists; re-run with --force to back it up and replace it"
      return 0
    fi
    backup_path "$target"
  fi

  run mkdir -p "$(dirname "$target")"
  run ln -sfn "$source" "$target"
  log_success "Linked $target -> $source"
}

append_managed_block() {
  local rc_file="$1" source_file="$2" marker="${3:-dotfiles-wsl}"

  if ((DRY_RUN)); then
    log_info "[dry-run] would ensure $rc_file sources $source_file"
    return 0
  fi

  mkdir -p "$(dirname "$rc_file")"
  touch "$rc_file"

  python3 - "$rc_file" "$source_file" "$marker" <<'PY'
import sys

path, source, marker = sys.argv[1:4]
start = f"# >>> {marker} >>>"
end = f"# <<< {marker} <<<"

with open(path, encoding="utf-8") as handle:
    lines = handle.read().splitlines()

result = []
skipping = False
for line in lines:
    if line == start:
        skipping = True
        continue
    if line == end:
        skipping = False
        continue
    if not skipping:
        result.append(line)

while result and result[-1] == "":
    result.pop()

result.extend([
    "",
    start,
    f'[ -f "{source}" ] && . "{source}"',
    end,
    "",
])

with open(path, "w", encoding="utf-8") as handle:
    handle.write("\n".join(result))
PY

  log_success "Ensured $rc_file sources $source_file"
}

ensure_secrets_file() {
  local file="$1" header="$2"

  if [[ -e "$file" ]]; then
    return 0
  fi

  if ((DRY_RUN)); then
    log_info "[dry-run] would create $file"
    return 0
  fi

  mkdir -p "$(dirname "$file")"
  printf '%s\n' "$header" > "$file"
  chmod 600 "$file"
  log_info "Created $file (mode 600) for local secrets"
}
