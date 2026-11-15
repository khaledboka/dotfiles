#!/usr/bin/env bash
# Shared helpers for the manual macOS configuration scripts.

set -euo pipefail

CONFIG_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "$CONFIG_DIR/../../.." && pwd)"

FORCE="${FORCE:-0}"
DRY_RUN="${DRY_RUN:-0}"
SHOW_HELP=0
export FORCE DRY_RUN

if [[ -t 2 ]]; then
  C_RESET=$'\033[0m'
  C_BLUE=$'\033[34m'
  C_CYAN=$'\033[36m'
  C_GREEN=$'\033[32m'
  C_YELLOW=$'\033[33m'
  C_RED=$'\033[31m'
  C_DIM=$'\033[2m'
else
  C_RESET=""
  C_BLUE=""
  C_CYAN=""
  C_GREEN=""
  C_YELLOW=""
  C_RED=""
  C_DIM=""
fi

log_info() { printf '%s[INFO ]%s %s\n' "$C_BLUE" "$C_RESET" "$*" >&2; }
log_step() { printf '%s[STEP ]%s %s\n' "$C_CYAN" "$C_RESET" "$*" >&2; }
log_skip() { printf '%s[SKIP ]%s %s\n' "$C_DIM" "$C_RESET" "$*" >&2; }
log_success() { printf '%s[ OK  ]%s %s\n' "$C_GREEN" "$C_RESET" "$*" >&2; }
log_warn() { printf '%s[WARN ]%s %s\n' "$C_YELLOW" "$C_RESET" "$*" >&2; }
log_error() { printf '%s[ERROR]%s %s\n' "$C_RED" "$C_RESET" "$*" >&2; }
die() {
  printf '%s[ERROR]%s %s\n' "$C_RED" "$C_RESET" "$*" >&2
  exit 1
}

usage_config() {
  local tool="$1"
  cat >&2 <<EOF
Usage: $0 [--force] [--dry-run] [--help]

Apply the macOS configuration for $tool.

  -f, --force        replace an existing config
      --dry-run      show what would happen without changing anything
  -h, --help         show this help
EOF
}

parse_config_args() {
  while (($#)); do
    case "$1" in
      -f|--force) FORCE=1 ;;
      --dry-run) DRY_RUN=1 ;;
      -h|--help) SHOW_HELP=1 ;;
      *) die "Unknown option: $1 (try --help)" ;;
    esac
    shift
  done
  export FORCE DRY_RUN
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

  if [[ -L "$target" ]] && [[ "$(readlink "$target" 2>/dev/null || true)" == "$source" ]]; then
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

  mkdir -p "$(dirname "$target")"
  ln -sfn "$source" "$target"
  log_success "Linked $target -> $source"
}

copy_config() {
  local source="$1" target="$2"

  [[ -f "$source" ]] || die "Config source does not exist: $source"

  if [[ -d "$target" ]]; then
    die "$target is a directory; cannot copy a file over it"
  fi

  if ((DRY_RUN)); then
    log_info "[dry-run] would copy $source -> $target"
    return 0
  fi

  if [[ -e "$target" || -L "$target" ]]; then
    if ((FORCE == 0)); then
      log_skip "$target exists; re-run with --force to back it up and replace it"
      return 0
    fi
    backup_path "$target"
  fi

  mkdir -p "$(dirname "$target")"
  cp "$source" "$target"
  log_success "Copied $source -> $target"
}

apply_config_dir() {
  local app="$1" target="$2"
  local shared="$REPO_ROOT/.config/$app"
  local override="$REPO_ROOT/.config/overrides/macos/$app"

  [[ -d "$shared" ]] || die "Config directory does not exist: $shared"

  if [[ -d "$override" ]]; then
    if ((DRY_RUN)); then
      log_info "[dry-run] would copy $shared + override $override -> $target"
      return 0
    fi
    if [[ -e "$target" || -L "$target" ]]; then
      if ((FORCE == 0)); then
        log_skip "$target exists; re-run with --force to back it up and replace it"
        return 0
      fi
      backup_path "$target"
    fi
    mkdir -p "$(dirname "$target")"
    cp -R "$shared" "$target"
    cp -R "$override/." "$target/"
    log_success "Copied $shared with macOS overrides -> $target"
    return 0
  fi

  link_config "$shared" "$target"
}

apply_config_file() {
  local app="$1" file="$2" target="$3"
  local shared="$REPO_ROOT/.config/$app/$file"
  local override="$REPO_ROOT/.config/overrides/macos/$app/$file"

  [[ -f "$shared" ]] || die "Config file does not exist: $shared"

  if [[ -f "$override" ]]; then
    copy_config "$override" "$target"
  else
    link_config "$shared" "$target"
  fi
}
