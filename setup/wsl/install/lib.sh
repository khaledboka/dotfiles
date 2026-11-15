#!/usr/bin/env bash
# Shared helpers for the dotfiles WSL setup scripts.
#
# Every setup/wsl/install/tools/<tool>.sh script sources this file. Keep the
# functions small, keep logging on stderr, and make every operation safe to
# re-run.

set -euo pipefail

SCRIPTS_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
WSL_DIR="$(cd -- "$SCRIPTS_DIR/.." && pwd)"
REPO_ROOT="$(cd -- "$WSL_DIR/../.." && pwd)"
LOCAL_BIN="${HOME}/.local/bin"
LOCAL_OPT="${HOME}/.local/opt"
LOCAL_SHARE="${HOME}/.local/share"
STATE_FILE="${DOTFILES_STATE_FILE:-$SCRIPTS_DIR/state.json}"

FORCE="${FORCE:-0}"
DRY_RUN="${DRY_RUN:-0}"
SHOW_HELP=0
export FORCE DRY_RUN

export PATH="$HOME/.cargo/bin:$LOCAL_BIN:$PATH"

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

_log() {
  local level="$1" color="$2"
  shift 2
  printf '%s[%-5s]%s %s %s\n' "$color" "$level" "$C_RESET" "$(date -u +%H:%M:%S)" "$*" >&2
}

log_info() { _log INFO "$C_BLUE" "$*"; }
log_step() { _log STEP "$C_CYAN" "$*"; }
log_skip() { _log SKIP "$C_DIM" "$*"; }
log_warn() { _log WARN "$C_YELLOW" "$*"; }
log_error() { _log ERROR "$C_RED" "$*"; }
log_success() { _log OK "$C_GREEN" "$*"; }

die() {
  log_error "$*"
  exit 1
}

usage_common() {
  local tool="$1"
  cat >&2 <<EOF
Usage: $0 [--force] [--dry-run] [--help]

Install or verify $tool.

  -f, --force    reinstall even when the tool is already present
      --dry-run  show what would happen without changing the system
  -h, --help     show this help
EOF
}

parse_common_args() {
  while (($#)); do
    case "$1" in
      -f|--force) FORCE=1 ;;
      --dry-run) DRY_RUN=1 ;;
      -h|--help) SHOW_HELP=1 ;;
      *) die "Unknown option: $1 (try --help)" ;;
    esac
    shift
  done
}

have() { command -v "$1" >/dev/null 2>&1; }

require_cmd() {
  if ((DRY_RUN)); then
    log_info "[dry-run] would require command: $1"
    return 0
  fi
  have "$1" || die "$1 is required; install it first"
}

require_node() {
  if ((DRY_RUN)); then
    log_info "[dry-run] would require Node.js/npm"
    return 0
  fi
  have node && have npm || die "Node.js/npm required; run setup/wsl/install/tools/node.sh first"
}

require_go() {
  if ((DRY_RUN)); then
    log_info "[dry-run] would require Go"
    return 0
  fi
  have go || die "Go required; run setup/wsl/install/tools/go.sh first"
}

require_rust() {
  if ((DRY_RUN)); then
    log_info "[dry-run] would require Rust/Cargo"
    return 0
  fi
  have cargo || die "Rust/Cargo required; run setup/wsl/install/tools/rustup.sh first"
}

run() {
  if ((DRY_RUN)); then
    log_info "[dry-run] $*"
    return 0
  fi
  "$@"
}

as_root() {
  if ((EUID == 0)); then
    "$@"
  else
    if ! have sudo; then
      die "sudo is required for this operation"
    fi
    sudo "$@"
  fi
}

ensure_local_dirs() {
  run mkdir -p "$LOCAL_BIN" "$LOCAL_OPT" "$LOCAL_SHARE"
}

ensure_curl() {
  if ! have curl; then
    apt_install curl ca-certificates
  fi
}

apt_update_once() {
  have apt-get || die "apt-get not found; these scripts target Ubuntu/WSL"
  local cache_dir="${XDG_CACHE_HOME:-$HOME/.cache}/dotfiles"
  local stamp="$cache_dir/apt-update.stamp"
  run mkdir -p "$cache_dir"
  if [[ -f "$stamp" ]] && [[ -n "$(find "$stamp" -mmin -60 -print -quit 2>/dev/null)" ]]; then
    return 0
  fi
  log_info "Refreshing apt package lists"
  run as_root env DEBIAN_FRONTEND=noninteractive apt-get update -qq
  run touch "$stamp"
}

apt_available() {
  apt_update_once
  apt-cache show "$1" >/dev/null 2>&1
}

apt_install() {
  (($#)) || die "apt_install: no packages given"
  apt_update_once
  log_info "Installing via apt: $*"
  run as_root env DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends "$@"
}

apt_install_optional() {
  local available=() pkg
  for pkg in "$@"; do
    if apt_available "$pkg"; then
      available+=("$pkg")
    else
      log_warn "apt package not available: $pkg"
    fi
  done
  ((${#available[@]})) || return 1
  apt_install "${available[@]}"
}

apt_install_first_available() {
  local pkg
  for pkg in "$@"; do
    if apt_available "$pkg"; then
      apt_install "$pkg"
      return 0
    fi
  done
  return 1
}

download() {
  local url="$1" out="$2"
  ensure_local_dirs
  ensure_curl
  if have curl; then
    run curl -fL --retry 3 --connect-timeout 15 -o "$out" "$url"
  elif have wget; then
    run wget -q -O "$out" "$url"
  else
    die "curl or wget is required"
  fi
}

github_latest_json() {
  local repo="$1"
  ensure_curl
  if [[ -n "${GITHUB_TOKEN:-}" ]]; then
    curl -fsSL -H "Authorization: Bearer ${GITHUB_TOKEN}" \
      "https://api.github.com/repos/${repo}/releases/latest"
  else
    curl -fsSL "https://api.github.com/repos/${repo}/releases/latest"
  fi
}

github_asset_url() {
  local repo="$1" regex="$2"
  github_latest_json "$repo" | python3 -c '
import json
import re
import sys

pattern = re.compile(sys.argv[1])
data = json.load(sys.stdin)
for asset in data.get("assets", []):
    if pattern.search(asset["name"]):
        print(asset["browser_download_url"])
        break
else:
    sys.exit(1)
' "$regex"
}

arch_github() {
  case "$(uname -m)" in
    x86_64|amd64) echo x86_64 ;;
    aarch64|arm64) echo arm64 ;;
    *) die "Unsupported architecture: $(uname -m)" ;;
  esac
}

arch_go() {
  case "$(uname -m)" in
    x86_64|amd64) echo amd64 ;;
    aarch64|arm64) echo arm64 ;;
    *) die "Unsupported architecture: $(uname -m)" ;;
  esac
}

arch_node() {
  case "$(uname -m)" in
    x86_64|amd64) echo x64 ;;
    aarch64|arm64) echo arm64 ;;
    *) die "Unsupported architecture: $(uname -m)" ;;
  esac
}

install_github_binary() {
  local repo="$1" asset_regex="$2" binary="$3"
  local url tmp found

  if ((DRY_RUN)); then
    log_info "[dry-run] would install ${binary} from ${repo} (${asset_regex})"
    return 0
  fi

  ensure_local_dirs
  url="$(github_asset_url "$repo" "$asset_regex")" || die "No matching asset in ${repo}: ${asset_regex}"
  tmp="$(mktemp -d)"
  log_info "Downloading ${repo}: $(basename "$url")"
  download "$url" "$tmp/asset"

  case "$url" in
    *.tar.gz|*.tgz) tar -xzf "$tmp/asset" -C "$tmp" ;;
    *.tar.xz|*.txz) tar -xJf "$tmp/asset" -C "$tmp" ;;
    *.zip)
      if have unzip; then
        unzip -q "$tmp/asset" -d "$tmp"
      else
        python3 -m zipfile -e "$tmp/asset" "$tmp"
      fi
      ;;
    *.gz) gunzip -f "$tmp/asset" ;;
    *) : ;;
  esac

  found="$(find "$tmp" -type f -name "$binary" -perm -u+x -print -quit 2>/dev/null || true)"
  if [[ -z "$found" ]]; then
    found="$(find "$tmp" -type f -name "$binary" -print -quit 2>/dev/null || true)"
  fi
  [[ -n "$found" ]] || die "Binary ${binary} not found in ${repo} archive"

  install -m 0755 "$found" "$LOCAL_BIN/${binary}"
  rm -rf "$tmp"
  log_info "Installed ${binary} -> ${LOCAL_BIN}/${binary}"
}

github_install_latest() {
  # Usage: github_install_latest <repo> <asset-regex> <binary-name>
  install_github_binary "$@"
}

npm_global_install() {
  require_node
  ensure_local_dirs
  log_info "Installing via npm (user prefix): $*"
  run env npm_config_prefix="$HOME/.local" npm install -g "$@"
}

go_install() {
  require_go
  ensure_local_dirs
  log_info "Installing via go: $*"
  run env GOBIN="$LOCAL_BIN" go install "$@"
}

cargo_install() {
  require_rust
  log_info "Installing via cargo: $*"
  run cargo install --locked "$@"
}

link_local_bin() {
  local source="$1" name="$2"
  ensure_local_dirs
  [[ -n "$source" ]] || die "link_local_bin: empty source"
  run ln -sf "$source" "$LOCAL_BIN/$name"
}

state_update() {
  local tool="$1" status="$2" version="${3:-}" method="${4:-}" note="${5:-}"
  if ((DRY_RUN)); then
    log_info "[dry-run] state ${tool}: ${status}"
    return 0
  fi
  mkdir -p "$(dirname "$STATE_FILE")"
  python3 - "$STATE_FILE" "$tool" "$status" "$version" "$method" "$note" <<'PY' || log_warn "Could not update state file: $STATE_FILE"
import datetime
import json
import os
import sys

path, tool, status, version, method, note = sys.argv[1:7]
data = {}
if os.path.exists(path):
    try:
        with open(path, encoding="utf-8") as handle:
            data = json.load(handle)
    except (OSError, ValueError):
        data = {}
data.setdefault("schema", 1)
data.setdefault("tools", {})
now = datetime.datetime.now(datetime.timezone.utc).replace(microsecond=0).isoformat()
data["updated_at"] = now
data["tools"][tool] = {
    "status": status,
    "version": version or None,
    "method": method or None,
    "note": note or None,
    "updated_at": now,
}
tmp = path + ".tmp"
with open(tmp, "w", encoding="utf-8") as handle:
    json.dump(data, handle, indent=2, sort_keys=True)
    handle.write("\n")
os.replace(tmp, path)
PY
}

state_status() {
  local tool="$1"
  [[ -f "$STATE_FILE" ]] || { echo "missing"; return 0; }
  python3 - "$STATE_FILE" "$tool" <<'PY' 2>/dev/null || echo "missing"
import json
import sys

with open(sys.argv[1], encoding="utf-8") as handle:
    data = json.load(handle)
print(data.get("tools", {}).get(sys.argv[2], {}).get("status", "missing"))
PY
}

state_summary() {
  [[ -f "$STATE_FILE" ]] || { log_warn "No state file yet: $STATE_FILE"; return 0; }
  python3 - "$STATE_FILE" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as handle:
    data = json.load(handle)
tools = data.get("tools", {})
if not tools:
    print("No tools recorded.")
    raise SystemExit(0)
print(f"{'TOOL':30} {'STATUS':10} {'VERSION':22} METHOD")
print("-" * 80)
for name, info in sorted(tools.items()):
    version = (info.get("version") or "-")[:22]
    print(f"{name[:30]:30} {info.get('status', '?'):10} {version:22} {info.get('method') or '-'}")
print(f"\nState file: {sys.argv[1]}")
print(f"Updated:    {data.get('updated_at', '-')}")
PY
}

tool_main() {
  # Usage: tool_main <tool> <method> <check_fn> <install_fn> <version_fn> [args...]
  local tool="$1" method="$2" check_fn="$3" install_fn="$4" version_fn="$5"
  shift 5
  parse_common_args "$@"

  if ((SHOW_HELP)); then
    usage_common "$tool"
    return 0
  fi

  if ((FORCE == 0)) && "$check_fn"; then
    local current_version
    current_version="$("$version_fn" 2>/dev/null | head -n1 || true)"
    log_skip "$tool is already installed${current_version:+ ($current_version)}"
    state_update "$tool" installed "$current_version" "$method" "already present"
    return 0
  fi

  log_step "Installing $tool"
  "$install_fn"

  if ((DRY_RUN)); then
    log_info "[dry-run] would verify and record $tool"
    return 0
  fi

  if ! "$check_fn"; then
    state_update "$tool" failed "" "$method" "verification failed"
    die "$tool: installation finished but verification failed"
  fi

  local version
  version="$("$version_fn" 2>/dev/null | head -n1 || true)"
  state_update "$tool" installed "$version" "$method"
  log_success "$tool installed${version:+ ($version)}"
}

tool_skip() {
  # Usage: tool_skip <tool> <method> <reason> [args...]
  local tool="$1" method="$2" reason="$3"
  shift 3
  parse_common_args "$@"
  if ((SHOW_HELP)); then
    usage_common "$tool"
    return 0
  fi
  state_update "$tool" skipped "" "$method" "$reason"
  log_warn "$tool skipped: $reason"
}

tool_installed() {
  # Usage: tool_installed <tool> <method> <version>
  local tool="$1" method="$2" version="${3:-}"
  state_update "$tool" installed "$version" "$method"
  log_success "$tool installed${version:+ ($version)}"
}

tool_failed() {
  # Usage: tool_failed <tool> <method> <reason>
  local tool="$1" method="$2" reason="$3"
  state_update "$tool" failed "" "$method" "$reason"
  die "$tool: $reason"
}
