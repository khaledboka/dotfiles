# Installer scripts

Every script in `wsl/scripts/` is listed here. Run a script directly or use `install-all.sh`.
All scripts support `--force`, `--dry-run` and `--help`.

## Base system

| Script | Installs | Method | Notes |
|---|---|---|---|
| `build-essential.sh` | build-essential | apt | gcc, make and headers for native builds |
| `unzip.sh` | unzip | apt | archive extraction used by Neovim/LazyVim |
| `bc.sh` | bc | apt | used by `.tmux.conf` for version comparison |
| `git.sh` | git | apt | WSL package is sufficient |
| `wget.sh` | wget | apt | usually already present |
| `gnupg.sh` | gnupg | apt | usually already present |
| `gnu-sed.sh` | sed | apt | verifies GNU sed is present |
| `bash.sh` | bash | apt | WSL already ships bash 5.x |
| `zsh.sh` | zsh | apt | needed by upstream wd; bash remains the default |

## Search, JSON and terminal

| Script | Installs | Method | Notes |
|---|---|---|---|
| `jq.sh` | jq | apt | JSON processor and state-file inspection |
| `ripgrep.sh` | ripgrep | apt | LazyVim/Telescope requirement |
| `fd.sh` | fd-find | apt + symlink | installs `fdfind`, links it as `fd` |
| `bat.sh` | bat | apt + symlink | installs `batcat`, links it as `bat` |
| `fzf.sh` | fzf | apt | fuzzy finder |
| `tmux.sh` | tmux + bc | apt | terminal multiplexer |
| `tpm.sh` | tmux plugin manager | git clone | run `prefix + I` in tmux after install |
| `neovim.sh` | Neovim stable | GitHub release | installed to `~/.local/opt/nvim`, linked into `~/.local/bin` |
| `lazygit.sh` | lazygit | GitHub release | latest Linux binary |
| `starship.sh` | starship | official installer | installed into `~/.local/bin` |
| `wd.sh` | wd | git clone | upstream is zsh-based; source manually, see README |

## Remaining shell and CLI tools

| Script | Installs | Method | Notes |
|---|---|---|---|
| `direnv.sh` | direnv | apt | per-directory environments |
| `git-delta.sh` | delta | apt | better diff pager |
| `gitmux.sh` | gitmux | GitHub release | optional tmux git status |
| `htop.sh` | htop | apt | process viewer |
| `btop.sh` | btop | apt | resource monitor |
| `tree-sitter.sh` | tree-sitter-cli | npm | CLI only; Neovim manages its own parsers |
| `watchman.sh` | watchman | apt (optional) | skipped with a clear reason if the Ubuntu release has no package |
| `aspell.sh` | aspell | apt | spell checker |
| `rclone.sh` | rclone | apt | cloud storage sync |
| `croc.sh` | croc | GitHub release | encrypted file transfer |
| `lazydocker.sh` | lazydocker | GitHub release | needs Docker for actual use |
| `gh.sh` | GitHub CLI | official apt repo | adds cli.github.com repository |
| `fx.sh` | fx | npm | interactive JSON viewer |
| `viu.sh` | viu | cargo | terminal image viewer; needs Rust |
| `unbound.sh` | unbound | apt | service is disabled after install to avoid DNS conflicts |
| `merve.sh` | merve library | library | no standalone install; provided by the Node.js build |
| `epsilon.sh` | epsilon | apt (optional) | legacy wavelet compressor; skipped when unavailable |
| `nbytes.sh` | nbytes library | library | no standalone install; provided by the Node.js build |

## Language runtimes and compilers

| Script | Installs | Method | Notes |
|---|---|---|---|
| `uv.sh` | uv | official installer | Python package and venv manager |
| `python-3.14.sh` | Python 3.14 | apt (uv fallback) | only Python runtime selected |
| `rustup.sh` | rustup | official installer | Rust toolchain manager |
| `rust.sh` | Rust stable | rustup | installs stable, rustfmt and clippy |
| `go.sh` | Go | official tarball | latest stable from go.dev |
| `node.sh` | Node.js 26 + npm | official tarball | latest v26 release from nodejs.org |
| `llvm.sh` | LLVM/Clang | apt | C/C++ toolchain |
| `gcc.sh` | gcc | apt | GNU C compiler |

## Editors, languages and Java

| Script | Installs | Method | Notes |
|---|---|---|---|
| `vim.sh` | vim | apt | fallback editor |
| `lua.sh` | Lua 5.5/5.4/5.3 | apt + symlink | first available version linked as `lua` |
| `luajit.sh` | LuaJIT | apt | Lua JIT runtime |
| `luarocks.sh` | LuaRocks | apt | Lua package manager |
| `rbenv.sh` | rbenv | apt | Ruby version manager |
| `ruby-build.sh` | ruby-build | apt | build definitions for rbenv |
| `ruby-2.7.sh` | Ruby 2.7.8 | rbenv | legacy Ruby; may need old OpenSSL to build |
| `openjdk-17.sh` | OpenJDK 17 | apt | recommended JDK for jdtls |
| `maven.sh` | Maven | apt | Java build tool |
| `gts.sh` | gts | npm | Google TypeScript Style |
| `golangci-lint.sh` | golangci-lint | official installer | Go linter |

## Documents, media and conversion

| Script | Installs | Method | Notes |
|---|---|---|---|
| `imagemagick.sh` | ImageMagick | apt | image conversion |
| `poppler.sh` | poppler-utils | apt | pdftotext, pdftoppm, etc. |
| `poppler-qt5.sh` | poppler Qt5 | apt (optional) | skipped when the package is unavailable |
| `tesseract.sh` | Tesseract + English | apt | OCR |
| `ghostscript.sh` | Ghostscript | apt | PDF/PostScript processing |
| `mermaid-cli.sh` | mermaid-cli (mmdc) | npm | may download Chromium on first use |
| `tectonic.sh` | Tectonic | apt or official installer | self-contained LaTeX engine |
| `graphviz.sh` | Graphviz | apt | dot graphs |

## WSL clipboard

| Script | Installs | Method | Notes |
|---|---|---|---|
| `win32yank.sh` | win32yank.exe | GitHub release | WSL clipboard bridge; interop must be enabled |

## Skipped / special entries

- `merve.sh` and `nbytes.sh` record `skipped`: they are libraries used by Node.js, not standalone CLIs.
- `epsilon.sh` records `skipped` when Ubuntu has no package for it.
- `poppler-qt5.sh` records `skipped` when the Qt5 Poppler package is unavailable.
- `unbound.sh` intentionally disables the `unbound` service after installation to avoid a port-53 conflict with `systemd-resolved`.
- `wd.sh` installs the upstream zsh-based script. It is not a bash-native tool.

## State

Runtime results are written to `wsl/state.json` (gitignored). See `../README.md` for the schema and `--status` usage.
