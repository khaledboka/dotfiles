#!/usr/bin/env bash
set -euo pipefail
# shellcheck source=lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/lib.sh"

# Ordered so dependencies (build tools, Node, Rust, Go) land before tools that
# need them. Keep this list in sync with the files in tools/.
SCRIPTS=(
  # Base system and package prerequisites
  build-essential unzip bc git wget gnupg gnu-sed bash zsh

  # Search, JSON and terminal helpers
  jq ripgrep fd bat

  # Language runtimes and compilers
  uv python-3.14 rustup rust go node llvm gcc

  # Requested terminal stack
  fzf tmux tpm xdg-utils neovim lazygit starship wd

  # Remaining shell and CLI tools
  direnv git-delta gitmux htop btop tree-sitter watchman aspell rclone croc
  lazydocker gh fx viu unbound merve epsilon nbytes

  # Editors, languages and Java
  vim lua luajit luarocks rbenv ruby-build ruby-2.7 openjdk-17 openjdk-21 maven gts
  golangci-lint

  # Documents, media and conversion
  imagemagick poppler poppler-qt5 tesseract ghostscript mermaid-cli tectonic
  graphviz

  # WSL clipboard bridge
  win32yank
)

ONLY=""
SKIP=""
KEEP_GOING=0
STATUS=0
LIST=0

usage() {
  cat >&2 <<EOF
Usage: $0 [options]

Run every WSL installer in dependency order.

Options:
  --list                 list installer names, one per line
  --status               show the JSON state file summary
  --only a,b,c           run only these installers
  --skip a,b,c           skip these installers
  --keep-going           continue after a failure and report at the end
  --force                reinstall already-present tools
  --dry-run              print actions without changing the system
  -h, --help             show this help

Examples:
  $0 --dry-run
  $0 --only neovim,fzf,tmux
  $0 --skip unbound,epsilon
  $0 --status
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
    --status) STATUS=1 ;;
    --only) shift; (($#)) || die "--only needs a value"; ONLY="$(append_csv "$ONLY" "$1")" ;;
    --skip) shift; (($#)) || die "--skip needs a value"; SKIP="$(append_csv "$SKIP" "$1")" ;;
    --keep-going) KEEP_GOING=1 ;;
    --force|-f) FORCE=1 ;;
    --dry-run) DRY_RUN=1 ;;
    -h|--help) usage; exit 0 ;;
    *) die "Unknown option: $1 (try --help)" ;;
  esac
  shift
done

if ((STATUS)); then
  state_summary
  exit 0
fi

if ((LIST)); then
  printf '%s\n' "${SCRIPTS[@]}"
  exit 0
fi

total=0
for name in "${SCRIPTS[@]}"; do
  if selected "$name" && ! skipped "$name"; then
    total=$((total + 1))
  fi
done

if ((total == 0)); then
  die "No installers selected"
fi

log_info "Running $total installer(s); state: $STATE_FILE"
failures=()
index=0

for name in "${SCRIPTS[@]}"; do
  selected "$name" || continue
  skipped "$name" && { log_skip "$name (--skip)"; continue; }

  script="$SCRIPTS_DIR/tools/$name.sh"
  if [[ ! -f "$script" ]]; then
    log_warn "Missing installer script: $script"
    failures+=("$name (missing)")
    ((KEEP_GOING)) || die "Missing installer script: $script"
    continue
  fi

  index=$((index + 1))
  log_step "[$index/$total] $name"

  args=()
  ((FORCE)) && args+=(--force)
  ((DRY_RUN)) && args+=(--dry-run)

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
  log_error "${#failures[@]} installer(s) failed: ${failures[*]}"
  exit 1
fi

log_success "All selected installers completed"
