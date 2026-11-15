# WSL setup

Configuration and installation are separated by purpose:

```text
.config/                 configuration payload
setup/wsl/install/       package and tool installers
setup/wsl/configure/     scripts that apply configuration
```

The scripts target **Windows 10/11 + WSL2 + Ubuntu 26.04**. They install
dependencies and CLI tools inside WSL. Windows GUI applications are out of
scope; use Windows Terminal or WezTerm for the terminal.

## Entry points

There is no top-level dispatcher. Run the platform scripts directly:

```bash
./setup/wsl/install/install-all.sh --dry-run
./setup/wsl/install/install-all.sh

./setup/wsl/configure/all.sh --dry-run
./setup/wsl/configure/all.sh
```

`install-all.sh` accepts `--list`, `--only`, `--skip`, `--keep-going`,
`--force`, `--dry-run`, and `--status`. Every tool installer also supports
`--force`, `--dry-run`, and `--help`.

## Installers

Each tool has one script under `setup/wsl/install/tools/`. Common examples:

```bash
./setup/wsl/install/tools/neovim.sh
./setup/wsl/install/tools/tmux.sh
./setup/wsl/install/tools/fzf.sh
./setup/wsl/install/tools/lazygit.sh
./setup/wsl/install/tools/openjdk-21.sh
./setup/wsl/install/tools/xdg-utils.sh
```

Some tools need a runtime first:

| Tool scripts | Run first |
|---|---|
| `fx`, `tree-sitter`, `gts`, `mermaid-cli` | `./setup/wsl/install/tools/node.sh` |
| `viu` | `./setup/wsl/install/tools/rustup.sh` |
| `ruby-2.7` | `./setup/wsl/install/tools/rbenv.sh` and `ruby-build.sh` |
| `tpm` | `./setup/wsl/install/tools/tmux.sh` |
| `python-3.14` fallback via `uv` | `./setup/wsl/install/tools/uv.sh` |

The selected package list and the Mac → WSL mapping are documented in
[`packages.md`](packages.md).

## Configuration scripts

`setup/wsl/configure/all.sh` applies the repository configuration. It supports
`--only`, `--skip`, `--keep-going`, `--force`, `--dry-run`, `--bootstrap`, and
`--set-default`.

| Script | Target | Notes |
|---|---|---|
| `nvim.sh` | `~/.config/nvim` → repo `.config/nvim` | `--bootstrap` runs `nvim --headless "+Lazy! sync" +qa` |
| `tmux.sh` | `~/.tmux.conf` → repo `.config/tmux/tmux.conf` | `--bootstrap` runs TPM's plugin installer |
| `fzf.sh` | `~/.config/fzf` → repo `.config/fzf` | Shell init comes from the zsh/bash config |
| `lazygit.sh` | `~/.config/lazygit` → repo `.config/lazygit` | Side-by-side diff helper included |
| `opencode.sh` | `~/.config/opencode` → repo `.config/opencode` | Only needed for the OpenCode CLI |
| `zsh.sh` | `~/.zshrc` ← repo `.config/shell/wsl/zshrc` | Installs Oh My Zsh + zsh-autosuggestions; copies the profile |
| `bash.sh` | `~/.config/dotfiles/bashrc` ← repo `.config/shell/wsl/bashrc` | Adds one managed source block to `~/.bashrc` |

Platform-specific overrides can be placed under
`.config/overrides/wsl/<app>/`. For directory configs, the configure script
copies the shared config and then overlays the override. For single-file configs
such as tmux, the override replaces the file. Without an override, the shared
config is linked as usual.

App configs are linked idempotently. If a target exists and does not point at the
repo, the script skips it unless you pass `--force`. With `--force`, the existing
path is backed up as:

```text
<path>.bak.YYYYMMDD-HHMMSS
```

The zsh profile is copied as a regular file, not linked. This keeps `~/.zshrc`
under your direct control and lets you replace it manually. The bashrc is linked
into `~/.config/dotfiles/bashrc` and sourced from `~/.bashrc` through one managed
block. See [`shell.md`](shell.md).

## State

Installer results are written to:

```text
setup/wsl/install/state.json
```

The file is gitignored. Show a summary with:

```bash
./setup/wsl/install/install-all.sh --status
```

## Bootstrapping plugins

Neovim and tmux work without `--bootstrap`; they fetch/install plugins on first
use. Use it when you want the configure script to do the work:

```bash
./setup/wsl/configure/nvim.sh --bootstrap
./setup/wsl/configure/tmux.sh --bootstrap
```

For tmux, TPM must already exist:

```bash
./setup/wsl/install/tools/tpm.sh
```

## Secrets

Keep secrets out of tracked files. The shell configs source these optional files:

```text
~/.config/dotfiles/secrets.zsh
~/.config/dotfiles/secrets.bash
```

They are created with mode `600` and live outside the repository.

## Troubleshooting

**A configuration path already exists**

The configure script skips it to avoid clobbering your setup. Re-run with
`--force`; the existing path is backed up first.

**fzf key bindings do not work**

The shell config calls `fzf --zsh` or `fzf --bash` when supported, then falls
back to the Ubuntu example files. Start a new shell after applying the config.

**`wd` does not change directories**

`wd` is zsh-only upstream. Use `zsh`; the bash config does not provide `wd`.

**The prompt is duplicated or Oh My Zsh runs twice**

Remove any previous Oh My Zsh setup from `~/.zshrc`; re-run
`./setup/wsl/configure/zsh.sh --force` to replace it with the managed profile.

**tmux shows a spinner forever**

An interrupted `tmux-resurrect` save can leave a spinner process behind:

```bash
pkill -f tmux_spinner.sh
tmux display-message -d 0 ''
```
