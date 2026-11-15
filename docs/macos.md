# macOS setup

macOS currently has a configure layer only. Package installation is deferred
until a macOS package plan exists; there is no `setup/macos/install/` directory.

```text
.config/                     configuration payload
setup/macos/configure/       scripts that apply configuration
```

## Entry points

There is no top-level dispatcher. Run the scripts directly:

```bash
./setup/macos/configure/all.sh --dry-run
./setup/macos/configure/all.sh
```

Available configuration scripts:

| Script | Target | Notes |
|---|---|---|
| `nvim.sh` | `~/.config/nvim` → repo `.config/nvim` | links the LazyVim config |
| `tmux.sh` | `~/.tmux.conf` → repo `.config/tmux/tmux.conf` | links the tmux config |
| `zsh.sh` | `~/.zshrc` ← repo `.config/shell/macos/zshrc` | copies the profile as a regular file |

`all.sh` supports `--list`, `--only`, `--skip`, `--keep-going`, `--force`, and
`--dry-run`. Individual scripts support `--force`, `--dry-run`, and `--help`.

## Requirements

- Oh My Zsh installed at `~/.oh-my-zsh` for the zsh profile.
- Homebrew for the packages referenced by the zsh profile.
- TPM (`~/.tmux/plugins/tpm`) if you want to install tmux plugins.

The macOS zsh profile initializes Homebrew, nvm, virtualenvwrapper, Terraform
completion, and `/usr/libexec/java_home`. See [`shell.md`](shell.md) for the
profile details.

## Configuration

Platform-specific overrides can be placed under
`.config/overrides/macos/<app>/`. For directory configs, the configure script
copies the shared config and then overlays the override. For single-file configs
such as tmux, the override replaces the file.

Application configs are linked idempotently. If a target exists and does not
point at the repo, the script skips it unless you pass `--force`. With
`--force`, the existing path is backed up as:

```text
<path>.bak.YYYYMMDD-HHMMSS
```

Shell profiles are copied, not linked, so `~/.zshrc` remains a regular file you
can replace manually.
