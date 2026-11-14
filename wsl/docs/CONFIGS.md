# Configuration scripts

Installers and configuration are separate on purpose. Run the installers in
`wsl/scripts/` first, then apply configurations manually with the scripts in
`wsl/configure/`.

```bash
./wsl/configure/all.sh --dry-run   # preview
./wsl/configure/all.sh             # apply
./wsl/configure/all.sh --bootstrap # also LazyVim + tmux plugins
./wsl/configure/all.sh --set-default # set zsh as login shell
```

Individual scripts:

```bash
./wsl/configure/nvim.sh
./wsl/configure/tmux.sh
./wsl/configure/fzf.sh
./wsl/configure/lazygit.sh
./wsl/configure/opencode.sh
./wsl/configure/zsh.sh
./wsl/configure/bash.sh
```

All configuration scripts accept `--dry-run`, `--force`, `--bootstrap`,
`--set-default` and `--help`. Options that do not apply to a script are ignored.

## What each script does

| Script | Target | Notes |
|---|---|---|
| `all.sh` | Runs every configuration script | Supports `--only`, `--skip`, `--keep-going` |
| `nvim.sh` | `~/.config/nvim` → repo `.config/nvim` | `--bootstrap` runs `nvim --headless "+Lazy! sync" +qa` |
| `tmux.sh` | `~/.tmux.conf` → repo `.config/.tmux.conf` | `--bootstrap` runs TPM's plugin installer |
| `fzf.sh` | `~/.config/fzf` → repo `.config/fzf` | Shell init comes from the zsh/bash config |
| `lazygit.sh` | `~/.config/lazygit` → repo `.config/lazygit` | Side-by-side diff helper included |
| `opencode.sh` | `~/.config/opencode` → repo `.config/opencode` | Use only if you use the OpenCode CLI |
| `zsh.sh` | `~/.zshrc` → `wsl/configure/files/zshrc` | Installs oh-my-zsh and zsh-autosuggestions |
| `bash.sh` | `~/.config/dotfiles/bashrc` → template | Adds one sourced block to `~/.bashrc` |

Linking is idempotent: if `~/.config/nvim` already points at the repo, the
script skips it. If a path already exists but does not point at the repo, the
script also skips it unless you pass `--force`. With `--force`, the existing
path is moved aside as:

```text
<path>.bak.YYYYMMDD-HHMMSS
```

## zsh configuration

`zsh.sh` does four things:

1. Clones oh-my-zsh to `~/.oh-my-zsh` if missing.
2. Clones `zsh-autosuggestions` into the oh-my-zsh custom plugins directory.
3. Links `wsl/configure/files/zshrc` to `~/.zshrc`.
4. Creates `~/.config/dotfiles/secrets.zsh` with mode `600` if missing.

The resulting zsh setup keeps the useful parts of the Mac `.zshrc`:

- oh-my-zsh with `git`, `zsh-autosuggestions`, `python`, `common-aliases`,
  `docker`, `docker-compose`, and `themes`
- starship prompt
- direnv hook
- fzf integration and the repo's `fzf.config`
- rbenv initialization
- upstream `wd` function
- `vim`/`lzd`/`lg` aliases
- `EDITOR`/`VISUAL=nvim`
- dynamic `JAVA_HOME` from the active `java`

It intentionally omits Mac-specific pieces:

- Homebrew, `/opt/homebrew`, `/usr/X11`, `libpq`, OpenSSL and Python `C_INCLUDE_PATH` paths
- Xcode, Android Studio, gcloud Downloads and Docker.app paths
- nvm, virtualenvwrapper, Terraform completion
- the Neovim API key

Set zsh as the login shell separately:

```bash
./wsl/configure/zsh.sh --set-default
# or
chsh -s "$(command -v zsh)"
```

## bash configuration

`bash.sh` does not replace `~/.bashrc`. It:

1. Links `wsl/configure/files/bashrc` to `~/.config/dotfiles/bashrc`.
2. Adds a managed block to `~/.bashrc`:

```bash
# >>> dotfiles-wsl >>>
[ -f "/home/<user>/.config/dotfiles/bashrc" ] && . "/home/<user>/.config/dotfiles/bashrc"
# <<< dotfiles-wsl <<<
```

3. Creates `~/.config/dotfiles/secrets.bash` with mode `600`.

Re-running the script replaces only that managed block.

## Bootstrapping plugins

Neovim and tmux work without `--bootstrap`; the tools fetch/install plugins on
first use. Use it when you want the configuration script to do the work:

```bash
./wsl/configure/nvim.sh --bootstrap
./wsl/configure/tmux.sh --bootstrap
```

For tmux, TPM must already exist:

```bash
./wsl/scripts/tpm.sh
```

## Secrets

Do not put secrets in tracked files. The shell configs source these optional
files:

```text
~/.config/dotfiles/secrets.zsh
~/.config/dotfiles/secrets.bash
```

They are created with mode `600` and are outside the repository. For example:

```bash
# ~/.config/dotfiles/secrets.zsh
export NEOVIM_OPENCODE_GO_API_KEY="..."
```

The Mac `.zshrc` contained an API key. It was deliberately **not** copied into
this repository. If that key is still active, rotate it and keep the new value
in the secrets file.

## Terminal emulators

The repo's `alacritty`, `kitty`, and `ghostty` configs are not linked by these
scripts. Those are host-side terminal applications; on Windows use Windows
Terminal or WezTerm. Only WezTerm was selected in the application checklist.

## Troubleshooting

**“zsh is not installed”**

```bash
./wsl/scripts/zsh.sh
```

**A configuration path already exists**

The script skips it to avoid clobbering your current setup. Re-run with
`--force`; the existing path is backed up as `.bak.YYYYMMDD-HHMMSS` before the
link is created.

**fzf key bindings do not work**

The shell config calls `fzf --zsh` or `fzf --bash` when supported, then falls
back to the Ubuntu example files. Start a new shell after applying the config.

**`wd` does not change directories**

`wd` is zsh-only upstream. Use `zsh`; the bash config does not provide `wd`.

**The prompt is duplicated or oh-my-zsh runs twice**

Remove any previous oh-my-zsh setup from `~/.zshrc`; this script replaces
`~/.zshrc` with the managed WSL file and backs up the old one.
