# dotfiles

Personal configuration files for terminal and development tooling.

## Layout

| Path | Purpose |
|---|---|
| `.config/` | All configuration: app configs, tmux, shell rc sources, optional overrides |
| `setup/wsl/` | WSL installation and configuration scripts |
| `setup/macos/` | macOS configuration scripts (installation deferred) |
| `docs/` | Documentation |

Inside `setup/`, `install/` installs packages and tools, while `configure/`
applies configuration from `.config/`.

## Quick start

WSL:

```bash
./setup/wsl/install/install-all.sh --dry-run
./setup/wsl/install/install-all.sh

./setup/wsl/configure/all.sh --dry-run
./setup/wsl/configure/all.sh
```

macOS:

```bash
./setup/macos/configure/all.sh --dry-run
./setup/macos/configure/all.sh
```

There is no top-level dispatcher. Run the platform scripts directly.

## Documentation

- [`docs/wsl.md`](docs/wsl.md) — WSL installers, configuration, state, troubleshooting
- [`docs/macos.md`](docs/macos.md) — macOS configuration
- [`docs/shell.md`](docs/shell.md) — zsh/bash profiles and targets
- [`docs/packages.md`](docs/packages.md) — package selection manifest
