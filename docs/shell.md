# Shell profiles

Shell startup files are configuration, but they are copied into fixed
`$HOME` paths because zsh and bash read them there.

| Profile | Source | Target |
|---|---|---|
| WSL / Ubuntu zsh | `.config/shell/wsl/zshrc` | `~/.zshrc` |
| WSL / Ubuntu bash | `.config/shell/wsl/bashrc` | `~/.config/dotfiles/bashrc` |
| macOS zsh | `.config/shell/macos/zshrc` | `~/.zshrc` |

## Install or replace

WSL:

```bash
./setup/wsl/configure/zsh.sh --dry-run
./setup/wsl/configure/zsh.sh --force
```

This installs Oh My Zsh and `zsh-autosuggestions` if missing, creates
`~/.config/dotfiles/secrets.zsh` with mode `600`, and copies the profile to
`~/.zshrc` as a regular file. An existing `~/.zshrc` is backed up as
`~/.zshrc.bak.YYYYMMDD-HHMMSS` when `--force` is used.

macOS:

```bash
./setup/macos/configure/zsh.sh --dry-run
./setup/macos/configure/zsh.sh --force
```

The macOS script only copies the profile; it does not install Homebrew, Oh My
Zsh, or packages. The profile expects Oh My Zsh to be present.

Bash on WSL:

```bash
./setup/wsl/configure/bash.sh --force
```

This links the bashrc into `~/.config/dotfiles/bashrc` and adds one managed
source block to `~/.bashrc`. It does not replace your entire `.bashrc`.

## Manual replacement

To replace `~/.zshrc` by hand:

```bash
mv ~/.zshrc ~/.zshrc.bak.$(date +%Y%m%d-%H%M%S)
cp .config/shell/wsl/zshrc ~/.zshrc
# or
cp .config/shell/macos/zshrc ~/.zshrc
```

## Differences

WSL / Ubuntu:

- Installs `wd` from upstream and wires its completion through `fpath`.
- Uses the Ubuntu fzf example files when `fzf --zsh` is unavailable.
- Derives `JAVA_HOME` from the active `java` binary.

macOS:

- Runs Homebrew `shellenv` for `/opt/homebrew` (Apple Silicon) or `/usr/local`
  (Intel).
- Adds Homebrew site completions, libpq, OpenSSL, and Python include paths.
- Adds Xcode, Android SDK, gcloud, and Docker.app paths.
- Uses Oh My Zsh's bundled `wd` plugin.
- Initializes `nvm`, `virtualenvwrapper`, and Terraform completion.
- Derives `JAVA_HOME` with `/usr/libexec/java_home`.

The macOS profile is reconstructed from the original platform notes. Adjust
formula names or paths if the machine uses different versions.

## Secrets

The profiles source these optional files when present:

```text
~/.config/dotfiles/secrets.zsh
~/.config/dotfiles/secrets.bash
```

Keep them mode `600` and outside the repository.
