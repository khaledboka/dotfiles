# WSL setup scripts

One shell script per selected tool, a shared helper, and a JSON state file. The
scripts target **Windows 10/11 + WSL2 + Ubuntu 26.04**.

They install **dependencies and CLI tools inside WSL**. They do **not** install
Windows GUI applications, edit `.bashrc`/`.zshrc`, or symlink this repo's config
files. Those steps are listed below as optional manual wiring.

See [`BREW_PACKAGES.md`](docs/BREW_PACKAGES.md) for the selection manifest,
[`SCRIPTS.md`](docs/SCRIPTS.md) for the installer reference, and
[`CONFIGS.md`](docs/CONFIGS.md) for the manual configuration mapping.

## Requirements

- WSL2 with Ubuntu 26.04
- `sudo` access
- Internet connection
- A clone of this repository

```bash
git clone <your-repo-url> ~/dotfiles
cd ~/dotfiles
```

## Quick start

Preview everything first:

```bash
./wsl/scripts/install-all.sh --dry-run
```

Install everything in dependency order:

```bash
./wsl/scripts/install-all.sh
```

If the executable bit was lost while copying the repo:

```bash
bash wsl/scripts/install-all.sh
```

Check what the state file says:

```bash
./wsl/scripts/install-all.sh --status
```

## Individual scripts

Each file under `wsl/scripts/` is independently runnable:

```bash
./wsl/scripts/neovim.sh
./wsl/scripts/fzf.sh
./wsl/scripts/lazygit.sh
./wsl/scripts/tmux.sh
./wsl/scripts/starship.sh
./wsl/scripts/wd.sh
```

All scripts support:

```bash
./wsl/scripts/neovim.sh --dry-run     # show actions, change nothing
./wsl/scripts/neovim.sh --force       # reinstall even if already present
./wsl/scripts/neovim.sh --help        # usage
```

Some tools need their runtime first:

| Tool scripts | Run first |
|---|---|
| `fx`, `tree-sitter`, `gts`, `mermaid-cli` | `./wsl/scripts/node.sh` |
| `viu` | `./wsl/scripts/rustup.sh` |
| `ruby-2.7` | `./wsl/scripts/rbenv.sh` and `./wsl/scripts/ruby-build.sh` |
| `tpm` | `./wsl/scripts/tmux.sh` |
| `python-3.14` fallback via `uv` | `./wsl/scripts/uv.sh` |

`install-all.sh` already uses this order.

## `install-all.sh` options

| Option | Meaning |
|---|---|
| `--list` | List all installer names, one per line |
| `--status` | Print the JSON state summary |
| `--only a,b,c` | Run only the named installers |
| `--skip a,b,c` | Skip the named installers |
| `--keep-going` | Continue after failures and report them at the end |
| `--force` | Reinstall/update already-present tools |
| `--dry-run` | Print actions without changing the system |
| `--help` | Usage |

Examples:

```bash
./wsl/scripts/install-all.sh --only neovim,fzf,tmux,lazygit,starship,wd
./wsl/scripts/install-all.sh --skip unbound,epsilon --keep-going
./wsl/scripts/install-all.sh --list
```

## Install methods

The scripts prefer Ubuntu's package manager where the package is current enough,
and official upstream installers/releases where it is not:

| Method | Tools |
|---|---|
| `apt` | Most system, CLI, language and document packages |
| GitHub releases | `neovim`, `lazygit`, `lazydocker`, `croc`, `gitmux`, `win32yank` |
| Official installers | `starship`, `uv`, `rustup`, `golangci-lint`, `tectonic` fallback |
| Official tarballs | `go`, `node` |
| npm | `fx`, `tree-sitter`, `gts`, `mermaid-cli` |
| cargo | `viu` |
| git source | `wd`, `tpm` |
| rbenv | `ruby-2.7` |
| official apt repo | `gh` |

Re-running a script is the update path. apt-based tools follow Ubuntu's
repository version; GitHub/installer-based tools fetch the current release.

## Configuration scripts

Installing a tool does not automatically apply this repo's configuration. The
manual configuration scripts live in `wsl/configure/` and are safe to run after
installation:

```bash
./wsl/configure/all.sh --dry-run
./wsl/configure/all.sh
./wsl/configure/all.sh --bootstrap
./wsl/configure/all.sh --set-default
```

Individual examples:

```bash
./wsl/configure/nvim.sh
./wsl/configure/nvim.sh --bootstrap
./wsl/configure/tmux.sh
./wsl/configure/zsh.sh
./wsl/configure/bash.sh
```

Existing config paths are left alone unless you pass `--force`; with `--force`
they are backed up as `*.bak.YYYYMMDD-HHMMSS` and replaced. See
[`docs/CONFIGS.md`](docs/CONFIGS.md) for the full mapping, including what was
adapted from the Mac `.zshrc`.

## State file

By default the state is written to:

```text
wsl/state.json
```

That file is gitignored. It is also available as
[`state.example.json`](state.example.json) so the shape is obvious.

Example:

```json
{
  "schema": 1,
  "updated_at": "2026-11-14T12:00:00+00:00",
  "tools": {
    "neovim": {
      "status": "installed",
      "version": "NVIM v0.12.6",
      "method": "github-release",
      "note": null,
      "updated_at": "2026-11-14T12:00:00+00:00"
    }
  }
}
```

Statuses:

| Status | Meaning |
|---|---|
| `installed` | Verified present after the script ran |
| `skipped` | Intentionally not installed, with a reason in `note` |
| `failed` | Installation or verification failed |
| not present | Script has not run yet |

Override the location when needed:

```bash
DOTFILES_STATE_FILE="$HOME/state/dotfiles.json" ./wsl/scripts/install-all.sh
```

Reset and re-record everything:

```bash
rm wsl/state.json
./wsl/scripts/install-all.sh --force
```

## Logging

- Timestamped messages go to stderr.
- Colors are used only when stderr is a terminal.
- Each script exits non-zero on failure, so `install-all.sh` can stop or keep
  going depending on `--keep-going`.
- To keep a transcript:

```bash
./wsl/scripts/install-all.sh 2>&1 | tee wsl/install.log
```

## Optional shell/config wiring

The installers deliberately leave your shell files and dotfiles alone. Wire them
up manually if you want the full repo experience.

### `~/.local/bin` on `PATH`

The scripts install into `~/.local/bin`; Rust installs into `~/.cargo/bin`. New
shells need both on `PATH`:

```bash
# ~/.bashrc
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) export PATH="$HOME/.local/bin:$PATH" ;;
esac
case ":$PATH:" in
  *":$HOME/.cargo/bin:"*) ;;
  *) export PATH="$HOME/.cargo/bin:$PATH" ;;
esac
```

### Starship

```bash
# ~/.bashrc
eval "$(starship init bash)"
```

### fzf

Ubuntu's fzf package ships key bindings and completion examples:

```bash
# ~/.bashrc
source /usr/share/doc/fzf/examples/key-bindings.bash
source /usr/share/doc/fzf/examples/completion.bash

export FZF_DEFAULT_OPTS_FILE="$HOME/.config/fzf/fzf.config"
```

The repo config is `.config/fzf/fzf.config`; it uses `--tmux center`, so fzf
needs tmux.

### wd

Upstream `wd` is a zsh script. It is installed at
`~/.local/share/wd/wd.sh` and linked as `~/.local/bin/wd` for executable
commands, but changing the parent shell's directory requires sourcing it:

```zsh
# ~/.zshrc
wd() {
  . "$HOME/.local/share/wd/wd.sh"
}
```

Bash remains the default shell; run `zsh` when you need `wd`, or use a
bash-native directory jumper instead.

### tmux and TPM

Link the repo tmux config, start tmux, and install plugins with `prefix + I`:

```bash
ln -sf "$PWD/.config/.tmux.conf" "$HOME/.tmux.conf"
tmux
# inside tmux: prefix + I
```

TPM is cloned to `~/.tmux/plugins/tpm` by `wsl/scripts/tpm.sh`.

### Neovim / LazyVim

```bash
mkdir -p "$HOME/.config"
ln -sfn "$PWD/.config/nvim" "$HOME/.config/nvim"
nvim
```

LazyVim will install its plugins on first start. `neovim.sh` installs the
CLI-side prerequisites (`ripgrep`, `fd`, build tools, unzip), but LSPs such as
`jdtls` also need `openjdk-17`, and TypeScript/Python LSPs benefit from
`node`/`python-3.14`.

### lazygit

```bash
mkdir -p "$HOME/.config"
ln -sfn "$PWD/.config/lazygit" "$HOME/.config/lazygit"
```

### win32yank

`wsl/scripts/win32yank.sh` puts `win32yank.exe` in `~/.local/bin`. WSL interop must
be enabled. Neovim can use it as the clipboard provider; check the Neovim
clipboard configuration before relying on `+`/`*` registers.

### Docker

`lazydocker` is only the TUI. Install Docker Desktop on Windows and enable
**Settings → Resources → WSL integration** for this distro.

### WezTerm

WezTerm is a Windows-side application. Install it from Windows:

```powershell
winget install wez.wezterm
```

Then point its WSL profile at this distro. Windows Terminal is also built in on
Windows 11 and needs no WSL-side installer.

## What is intentionally not installed

- Unchecked catalog entries: all Python versions except 3.14, `pipx`, `pipenv`,
  `virtualenv`, `virtualenvwrapper`, Terraform, Helm, OCI CLI, and `openjdk` 26.
- `merve.sh` and `nbytes.sh` record `skipped`: they are libraries used by the
  Node.js build, not standalone CLIs.
- `epsilon.sh` records `skipped` when Ubuntu has no package for it.
- Windows GUI apps are not installed by these scripts.
- Shell startup files and dotfile symlinks are not modified.

## Troubleshooting

**`E: Could not get lock /var/lib/dpkg/lock-frontend`**

Another apt process is running. Wait for it, or finish a previous run:

```bash
sudo dpkg --configure -a
sudo apt-get update
```

**`E: Unable to locate package ...`**

The package name or version may not exist in Ubuntu 26.04. Refresh lists and
check:

```bash
sudo apt-get update
apt-cache search <name>
```

The optional scripts (`watchman`, `poppler-qt5`, `epsilon`) fail or skip with a
clear message when the package is absent.

**A command works in the install script but not in a new shell**

`~/.local/bin` is not on `PATH`. Add the block from the shell wiring section and
start a new shell.

**GitHub API rate limit**

Set a token before running GitHub-release scripts:

```bash
export GITHUB_TOKEN=ghp_...
```

**`unbound` conflicts with DNS**

`unbound.sh` disables the service after installation. If you do not use it, skip
it:

```bash
./wsl/scripts/install-all.sh --skip unbound
```

**`wd` does not change directories**

`wd` is a zsh function, not a bash executable. See the `wd` section above.

**`$'\r': command not found` or scripts will not execute**

The repository may have been checked out with Windows line endings or without
the executable bit. Fix both:

```bash
sed -i 's/\r$//' wsl/scripts/*.sh
chmod +x wsl/scripts/*.sh
```

**Reinstalling or updating**

```bash
./wsl/scripts/install-all.sh --force
```

or force a single tool:

```bash
./wsl/scripts/neovim.sh --force
```

## Files

| Path | Purpose |
|---|---|
| `wsl/scripts/_lib.sh` | Shared logging, apt, download and state helpers |
| `wsl/scripts/install-all.sh` | Ordered runner |
| `wsl/scripts/<tool>.sh` | One installer per selected tool |
| `wsl/configure/_lib.sh` | Link, backup and managed-block helpers |
| `wsl/configure/<tool>.sh` | Manual configuration scripts |
| `wsl/configure/files/` | WSL shell config templates |
| `wsl/state.json` | Generated runtime state, gitignored |
| `wsl/state.example.json` | State file shape |
| `wsl/docs/SCRIPTS.md` | Script reference |
| `wsl/docs/CONFIGS.md` | Configuration reference |
| `wsl/docs/BREW_PACKAGES.md` | Selection manifest |
