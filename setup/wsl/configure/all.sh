#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=_lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/_lib.sh"

CONFIGS=(nvim tmux fzf lazygit opencode zsh bash)
ONLY=""
SKIP=""
KEEP_GOING=0
STATUS=0
LIST=0

usage() {
  cat >&2 <<EOF
Usage: $0 [options]

Apply the repository configurations to the current WSL user.

Options:
  --list                 list configuration script names
  --only a,b,c           apply only these configurations
  --skip a,b,c           skip these configurations
  --keep-going           continue after a failure and report at the end
  --force                replace/relink configurations
  --dry-run              show actions without changing anything
  --bootstrap            bootstrap LazyVim/tmux plugins where supported
  --set-default          set zsh as the login shell (zsh only)
  -h, --help             show this help

Examples:
  $0 --dry-run
  $0 --only nvim,tmux,zsh
  $0 --bootstrap
  $0 --set-default
EOF
}

append_csv() {
  local current="$1" value="$2"
  value="${value// /}"
  value="${value//.sh/}"
  if [[ -z "$current" ]]; then
    printf '%s' "$value"
  else
    printf '%s,%s' "$current" "$value"
  fi
}

selected() {
  local name="$1"
  [[ -z "$ONLY" || ",$ONLY," == *",$name,"* ]]
}

skipped() {
  local name="$1"
  [[ -n "$SKIP" && ",$SKIP," == *",$name,"* ]]
}

while (($#)); do
  case "$1" in
    --list) LIST=1 ;;
    --only) shift; (($#)) || die "--only needs a value"; ONLY="$(append_csv "$ONLY" "$1")" ;;
    --skip) shift; (($#)) || die "--skip needs a value"; SKIP="$(append_csv "$SKIP" "$1")" ;;
    --keep-going) KEEP_GOING=1 ;;
    --force|-f) FORCE=1 ;;
    --dry-run) DRY_RUN=1 ;;
    --bootstrap) BOOTSTRAP=1 ;;
    --set-default) SET_DEFAULT=1 ;;
    -h|--help) usage; exit 0 ;;
    *) die "Unknown option: $1 (try --help)" ;;
  esac
  shift
done

export FORCE DRY_RUN BOOTSTRAP SET_DEFAULT

if ((LIST)); then
  printf '%s\n' "${CONFIGS[@]}"
  exit 0
fi

total=0
for name in "${CONFIGS[@]}"; do
  if selected "$name" && ! skipped "$name"; then
    total=$((total + 1))
  fi
done

if ((total == 0)); then
  die "No configuration scripts selected"
fi

log_info "Applying $total configuration(s)"
failures=()
index=0

for name in "${CONFIGS[@]}"; do
  selected "$name" || continue
  skipped "$name" && { log_skip "$name (--skip)"; continue; }

  script="$CONFIG_DIR/$name.sh"
  if [[ ! -f "$script" ]]; then
    log_warn "Missing configuration script: $script"
    failures+=("$name (missing)")
    ((KEEP_GOING)) || die "Missing configuration script: $script"
    continue
  fi

  index=$((index + 1))
  log_step "[$index/$total] $name"

  args=()
  ((FORCE)) && args+=(--force)
  ((DRY_RUN)) && args+=(--dry-run)
  ((BOOTSTRAP)) && args+=(--bootstrap)
  ((SET_DEFAULT)) && args+=(--set-default)

  if bash "$script" "${args[@]}"; then
    continue
  fi

  failures+=("$name")
  if ((KEEP_GOING)); then
    log_warn "$name failed; continuing (--keep-going)"
  else
    die "$name failed"
  fi
done

if ((${#failures[@]})); then
  log_error "${#failures[@]} configuration(s) failed: ${failures[*]}"
  exit 1
fi

log_success "All selected configurations applied"
