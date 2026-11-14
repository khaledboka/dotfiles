# Mac → WSL package catalog

Sources: `brew list --versions | sort` and `ls -la /Applications` on the Mac host (2026-11-14).
Target: Windows + WSL2, Ubuntu 26.04.

**Homebrew selection:** all top-level packages are selected, with three scope overrides:

- **Python:** only `python@3.14` and `uv`; every other Python row is intentionally skipped.
- **Java:** `openjdk` 26 is skipped; `openjdk@17` is selected for `jdtls`.
- **Infrastructure:** deferred entirely at this stage.

**Application selection:** only WezTerm is selected at this stage; the remaining apps are unchecked or deferred.

Transitive libraries are **not** separate install targets. They arrive through their parent packages and are listed below for reference only.

**Scope:**

- Homebrew: 258 packages + `wd` → **60 selected top-level brew packages + `wd`**, 13 skipped (9 Python + 3 infrastructure + `openjdk`), 185 transitive libraries.
- `/Applications`: 59 unique apps (60 entries; OpenVPN folder + symlink merged, Python 3.12–3.14 grouped) → **1 selected for Windows/WSL (`WezTerm`)**, 58 unchecked/deferred.

Versions below are what the Mac currently has. They do not need to match on WSL: apt or the official upstream installer will pick the current version.

---

## 1. Requested tools

| Keep | Package    | Brew version | Notes                                                                                 |
| :--: | ---------- | ------------ | ------------------------------------------------------------------------------------- |
| [x]  | `neovim`   | 0.12.4       | LazyVim config. Needs `ripgrep`, `fd`, `gcc`, `make`, `unzip`; `jdtls` needs JDK 17+. |
| [x]  | `fzf`      | 0.73.1       | Repo config passes `--tmux center`, so this needs tmux + fzf >= 0.53.                 |
| [x]  | `lazygit`  | 0.62.2       | `.tmux.conf` binds `G` to lazygit.                                                    |
| [x]  | `tmux`     | 3.7b         | Config loads TPM plugins and uses `bc` for its version check.                         |
| [x]  | `starship` | 1.25.1       | Prompt. Needs a shell init line; installers won't edit `.bashrc` unless you ask.      |
| [x]  | `wd`       | —            | Not in the brew list, but requested. Shell function for directory warping.            |

## 2. Shell, prompt & terminal

| Keep | Package     | Brew version | Notes                                                                                 |
| :--: | ----------- | ------------ | ------------------------------------------------------------------------------------- |
| [x]  | `bash`      | 5.3.15       | Selected. WSL already ships bash 5.x; the installer verifies rather than duplicating. |
| [x]  | `zsh`       | 5.9.1        | Selected for parity. Bash remains the default login shell.                            |
| [x]  | `direnv`    | 2.37.1       | Per-directory environment variables.                                                  |
| [x]  | `git`       | 2.55.0       | Selected. The Ubuntu apt package satisfies this; no newer build required.             |
| [x]  | `git-delta` | 0.19.2       | Better diff pager; useful with lazygit.                                               |
| [x]  | `gitmux`    | 0.11.5       | Git status for tmux; optional for the current `.tmux.conf` theme.                     |
| [x]  | `gnupg`     | 2.5.20       | Selected. Ubuntu apt already provides it; installer verifies.                         |
| [x]  | `wget`      | 1.25.0       | Selected. Ubuntu apt already provides it; installer verifies.                         |
| [x]  | `gnu-sed`   | 4.10         | Selected. WSL already uses GNU sed; installer verifies.                               |

## 3. CLI & TUI utilities

| Keep | Package       | Brew version    | Notes                                                    |
| :--: | ------------- | --------------- | -------------------------------------------------------- |
| [x]  | `bat`         | 0.26.1          | `cat` with syntax highlighting.                          |
| [x]  | `fd`          | 10.4.2          | Fast find; required by LazyVim/Telescope.                |
| [x]  | `ripgrep`     | 15.2.0          | Fast grep; required by LazyVim/Telescope.                |
| [x]  | `jq`          | 1.8.2           | JSON processor; useful for the installer state file.     |
| [x]  | `fx`          | 39.2.0          | Interactive JSON viewer.                                 |
| [x]  | `htop`        | 3.5.1           | Process viewer.                                          |
| [x]  | `btop`        | 1.4.7           | Resource monitor; nicer htop.                            |
| [x]  | `viu`         | 1.6.1           | Terminal image viewer.                                   |
| [x]  | `croc`        | 10.4.4          | Simple encrypted file transfer.                          |
| [x]  | `rclone`      | 1.75.1          | Cloud storage sync.                                      |
| [x]  | `lazydocker`  | 0.24.4          | Docker TUI; assumes Docker is available inside WSL.      |
| [x]  | `gh`          | 2.95.0          | GitHub CLI.                                              |
| [x]  | `tree-sitter` | 0.26.11, 0.26.9 | Parser CLI; Neovim manages its own parsers, so optional. |
| [x]  | `watchman`    | 2026.06.15.00   | File watcher; only needed for React Native/Metro.        |
| [x]  | `aspell`      | 0.60.8.2        | Spell checker; nvim now uses harper-ls, so optional.     |
| [x]  | `unbound`     | 1.25.1          | DNS resolver; verify whether you actually use it.        |
| [x]  | `merve`       | 1.2.2_2         | Unrecognized; check `brew info merve` before keeping.    |
| [x]  | `epsilon`     | 0.9.2           | Unrecognized; check `brew info epsilon` before keeping.  |
| [x]  | `nbytes`      | 0.1.4           | Unrecognized; check `brew info nbytes` before keeping.   |

## 4. Editors, compilers & language toolchains

| Keep | Package         | Brew version                   | Notes                                                                 |
| :--: | --------------- | ------------------------------ | --------------------------------------------------------------------- |
| [x]  | `vim`           | 9.2.0650                       | apt vim is fine; Neovim is the main editor.                           |
| [x]  | `gcc`           | 16.1.0                         | apt build-essential provides it; needed by LazyVim/treesitter builds. |
| [x]  | `llvm`          | 22.1.8                         | Clang/LLVM; only if you develop C/C++.                                |
| [x]  | `go`            | 1.26.4                         | Go toolchain.                                                         |
| [x]  | `rust`          | 1.96.0                         | Brew standalone Rust; prefer rustup below.                            |
| [x]  | `rustup`        | 1.29.0_2                       | Rust toolchain manager (recommended over rust).                       |
| [x]  | `node`          | 26.7.0, 26.8.1, 26.5.0, 26.5.1 | Node.js; needed by several LSPs. Consider NodeSource or nvm.          |
| [x]  | `lua`           | 5.5.0                          | Lua 5.5; Neovim uses its own LuaJIT, so optional.                     |
| [x]  | `luajit`        | 2.1.1781602682, 2.1.1785763465 | LuaJIT; Neovim bundles its own, so optional.                          |
| [x]  | `luarocks`      | 3.13.0_1                       | Lua package manager; repo has a luarocks nvim plugin.                 |
| [x]  | `rbenv`         | 1.3.2                          | Ruby version manager.                                                 |
| [x]  | `ruby-build`    | 20260616                       | Build definitions for rbenv.                                          |
| [x]  | `ruby@2.7`      | 2.7.8_1                        | Old Ruby; only if a project pins 2.7.                                 |
| [ ]  | `openjdk`       | 26.0.1                         | JDK 26; jdtls works with 17+, but an LTS JDK is safer.                |
| [x]  | `openjdk@17`    | 17.0.20.1                      | JDK 17 LTS; recommended for jdtls.                                    |
| [x]  | `maven`         | 3.9.16                         | Java build tool.                                                      |
| [x]  | `gts`           | 0.7.6_3                        | Google TypeScript Style.                                              |
| [x]  | `golangci-lint` | 2.12.2                         | Go linter.                                                            |

## 5. Python tooling

> **Decision:** only `python@3.14` and `uv` are selected. The other Python runtimes and wrappers are skipped.

| Keep | Package             | Brew version        | Notes                                               |
| :--: | ------------------- | ------------------- | --------------------------------------------------- |
| [ ]  | `python@3.9`        | 3.9.25              | Skipped — only `python@3.14` and `uv` are selected. |
| [ ]  | `python@3.10`       | 3.10.20_3           | Skipped — only `python@3.14` and `uv` are selected. |
| [ ]  | `python@3.11`       | 3.11.15_3, 3.11.4_1 | Skipped — only `python@3.14` and `uv` are selected. |
| [ ]  | `python@3.12`       | 3.12.13_4           | Skipped — only `python@3.14` and `uv` are selected. |
| [ ]  | `python@3.13`       | 3.13.14             | Skipped — only `python@3.14` and `uv` are selected. |
| [x]  | `python@3.14`       | 3.14.6, 3.14.8      | Selected — the only Python runtime needed.          |
| [ ]  | `pipx`              | 1.14.1              | Skipped — only `python@3.14` and `uv` are selected. |
| [ ]  | `pipenv`            | 2026.6.2            | Skipped — only `python@3.14` and `uv` are selected. |
| [x]  | `uv`                | 0.12.2              | Selected — Python package/venv manager.             |
| [ ]  | `virtualenv`        | 21.5.1              | Skipped — only `python@3.14` and `uv` are selected. |
| [ ]  | `virtualenvwrapper` | 6.1.1_2             | Skipped — only `python@3.14` and `uv` are selected. |

## 6. Infrastructure & cloud — deferred

> **Decision:** deferred; nothing in this section is installed at this stage.

| Keep | Package     | Brew version | Notes                                                  |
| :--: | ----------- | ------------ | ------------------------------------------------------ |
| [ ]  | `terraform` | 1.14.6       | Deferred — infrastructure is not needed at this stage. |
| [ ]  | `helm`      | 4.2.2        | Deferred — infrastructure is not needed at this stage. |
| [ ]  | `oci-cli`   | 3.94.1       | Deferred — infrastructure is not needed at this stage. |

## 7. Documents, media & conversion

| Keep | Package       | Brew version | Notes                                          |
| :--: | ------------- | ------------ | ---------------------------------------------- |
| [x]  | `imagemagick` | 7.1.2-31     | Image convert/identify.                        |
| [x]  | `poppler`     | 26.06.0      | pdftotext, pdftoppm and friends.               |
| [x]  | `poppler-qt5` | 26.06.0      | Qt PDF utilities.                              |
| [x]  | `tesseract`   | 5.5.3        | OCR engine.                                    |
| [x]  | `ghostscript` | 10.07.1      | PDF/PostScript processor.                      |
| [x]  | `mermaid-cli` | 11.17.0      | Render Mermaid diagrams; needs Node/Puppeteer. |
| [x]  | `tectonic`    | 0.17.0       | Self-contained LaTeX engine.                   |
| [x]  | `graphviz`    | 15.0.0       | dot graph renderer.                            |

## 8. Transitive libraries — automatic, not direct installs

These are pulled in automatically as dependencies. They are grouped for reference; they are **not** checked or installed one by one. If a specific library ever needs an explicit version, add it to the Extras section below.

### Compression, archives & serialization

- `brotli` (1.2.0)
- `c-blosc` (1.21.6)
- `libaec` (1.1.7)
- `libarchive` (3.8.7, 3.8.9)
- `libb2` (0.98.1)
- `libdeflate` (1.25)
- `lz4` (1.10.0)
- `lzo` (2.10)
- `minizip` (1.3.2_1)
- `snappy` (1.2.2)
- `xxhash` (0.8.3)
- `xz` (5.8.4)
- `zstd` (1.5.7_1)
- `json-c` (0.19)
- `libyaml` (0.2.5)
- `md4c` (0.5.3)

### C/C++ core, build & math

- `abseil` (20260107.1)
- `autoconf` (2.73)
- `boost` (1.90.0_1)
- `double-conversion` (3.4.0)
- `eigen` (5.0.1)
- `fmt` (12.2.0)
- `gflags` (2.3.0)
- `glog` (0.7.1)
- `gmp` (6.3.0)
- `highway` (1.4.0)
- `isl` (0.27)
- `libmpc` (1.4.1)
- `libtool` (2.6.2)
- `m4` (1.4.21)
- `mpfr` (4.2.2)
- `openblas` (0.3.33)
- `pkgconf` (2.5.1)
- `qhull` (2020.2)
- `re2` (2025-11-05)
- `simdjson` (4.6.4, 4.6.11, 4.6.7, 4.6.6)
- `simdutf` (9.1.0)
- `utf8proc` (2.11.3)
- `z3` (4.16.0)
- `oniguruma` (6.9.10)
- `pcre2` (10.47_1)
- `libomp` (22.1.8)

### Internationalization (i18n)

- `gettext` (1.0)
- `icu4c@78` (78.3)

### RPC, XML & parsing

- `grpc` (1.81.1_1)
- `protobuf` (35.1)
- `thrift` (0.23.0)
- `libxml2` (2.15.3)
- `xerces-c` (3.3.0)
- `uriparser` (1.0.2)
- `ada-url` (4.0.0)
- `llhttp` (9.4.3)

### Meta/Facebook RPC stack

- `edencommon` (2026.06.15.00)
- `fb303` (2026.06.15.00)
- `fbthrift` (2026.06.15.00)
- `fizz` (2026.06.15.00)
- `folly` (2026.06.15.00_1)
- `wangle` (2026.06.15.00)

### AWS SDK stack

- `aws-c-auth` (0.10.3)
- `aws-c-cal` (0.9.14)
- `aws-c-common` (0.14.0)
- `aws-c-compression` (0.3.2)
- `aws-c-event-stream` (0.7.1)
- `aws-c-http` (0.11.0)
- `aws-c-io` (0.27.2)
- `aws-c-mqtt` (0.16.0)
- `aws-c-s3` (0.12.6)
- `aws-c-sdkutils` (0.2.5)
- `aws-checksums` (0.2.10)
- `aws-crt-cpp` (0.40.1)
- `aws-sdk-cpp` (1.11.825)

### Networking, TLS, auth & crypto

- `c-ares` (1.34.8)
- `ca-certificates` (2026-09-25, 2026-08-13)
- `gnutls` (3.8.13_2)
- `gpgme` (2.1.0)
- `gpgmepp` (2.1.0)
- `krb5` (1.22.2)
- `libassuan` (3.0.2)
- `libgcrypt` (1.12.2)
- `libgpg-error` (1.61)
- `libidn` (1.44)
- `libidn2` (2.3.8)
- `libksba` (1.8.0)
- `libnghttp2` (1.70.0)
- `libnghttp3` (1.18.0)
- `libngtcp2` (1.25.0)
- `libsodium` (1.0.22)
- `libssh2` (1.11.1_1)
- `libtasn1` (4.21.0)
- `libunistring` (1.4.2)
- `nettle` (4.0)
- `npth` (1.8)
- `nspr` (4.39)
- `nss` (3.125)
- `openssl@1.1` (1.1.1w)
- `openssl@3` (3.6.4, 3.6.3, 3.6.5)
- `p11-kit` (0.26.2)
- `pinentry` (1.3.2)
- `s2n` (1.7.4)
- `libevent` (2.1.13)
- `libuv` (1.52.1)

### Graphics, fonts & X11

- `cairo` (1.18.4)
- `fontconfig` (2.18.3)
- `freetype` (2.14.3)
- `fribidi` (1.0.16)
- `gdk-pixbuf` (2.44.6_1)
- `glib` (2.88.1, 2.88.3)
- `gobject-introspection` (1.86.0_2)
- `graphite2` (1.3.15)
- `harfbuzz` (14.2.1, 14.4.0)
- `imlib2` (1.12.6)
- `libdatrie` (0.2.14)
- `libthai` (1.0.30)
- `librsvg` (2.62.3)
- `libx11` (1.8.13)
- `libxau` (1.0.12)
- `libxcb` (1.17.0)
- `libxdmcp` (1.1.5)
- `libxext` (1.3.7)
- `libxft` (2.3.9)
- `libxrender` (0.9.12)
- `pango` (1.58.2)
- `pixman` (0.46.4)
- `qt@5` (5.15.19)
- `xorgproto` (2025.1)
- `little-cms2` (2.19.1)

### Image, video & PDF

- `aom` (3.14.1, 3.15.0)
- `dav1d` (1.5.3)
- `gd` (2.3.3_6)
- `giflib` (6.1.3)
- `imath` (3.2.2)
- `jasper` (4.2.9)
- `jbig2dec` (0.20)
- `jpeg-turbo` (3.2.0)
- `jpeg-xl` (0.11.2)
- `leptonica` (1.87.0)
- `libavif` (1.4.2)
- `libde265` (1.1.2, 1.1.1)
- `libheif` (1.23.0, 1.23.4)
- `liblerc` (4.1.0)
- `libpng` (1.6.58)
- `libtiff` (4.7.2)
- `libvmaf` (3.2.0)
- `netpbm` (11.02.23)
- `openexr` (3.4.13)
- `openjpeg` (2.5.4)
- `openjph` (0.29.0)
- `webp` (1.6.0)
- `x265` (4.3)

### Geo, data & scientific

- `apache-arrow` (24.0.0_5)
- `cfitsio` (4.6.4)
- `cgal` (6.2)
- `freexl` (2.0.0)
- `gdal` (3.13.1_1)
- `geos` (3.14.1)
- `hdf5` (2.1.1)
- `libdap` (3.21.1_1)
- `libgeotiff` (1.7.4)
- `libkml` (1.3.0_1)
- `libspatialite` (5.1.0_4)
- `librttopo` (1.1.0)
- `netcdf` (4.10.0)
- `proj` (9.8.1)
- `sfcgal` (2.3.0)

### Databases

- `gdbm` (1.26)
- `libpq` (18.4)
- `sqlite` (3.53.4)
- `unixodbc` (3.2.14)

### Python runtime libraries

- `certifi` (2026.6.17, 2026.7.22)
- `cffi` (2.1.1)
- `cryptography` (50.0.2)
- `mpdecimal` (4.0.1)
- `numpy` (2.4.6)
- `pycparser` (3.0)

### System, terminal & misc libraries

- `hdrhistogram_c` (0.11.10)
- `libffi` (3.8.0)
- `libgit2` (1.9.4)
- `libusb` (1.0.30)
- `lpeg` (1.1.0_2)
- `luv` (1.52.1-0)
- `ncurses` (6.6)
- `popt` (1.19)
- `readline` (8.3.6)
- `unibilium` (2.1.2)
- `uvwasi` (0.0.23)

---

## 9. macOS applications (`/Applications`) → Windows/WSL

`[x]` means the app has a viable Windows/WSL path and is selected for the new laptop. `[ ]` means macOS-only, macOS-specific, or superseded by the WSL setup. GUI apps are installed on Windows (winget/manual), not by the WSL shell scripts.

### Terminals

**Recommended regardless:** Windows Terminal (built-in on Windows 11) with a WSL profile.

| Keep | macOS app       | Windows/WSL equivalent                                 | Notes                                                                                                                          |
| :--: | --------------- | ------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------ |
| [ ]  | `Alacritty.app` | Alacritty for Windows                                  | Repo has `.config/alacritty`; config path differs on Windows.                                                                  |
| [ ]  | `Ghostty.app`   | No official Windows build; WezTerm or Windows Terminal | No official Windows app as of 2026-11. Repo config remains useful on macOS/Linux, or with a libghostty-based Windows terminal. |
| [ ]  | `iTerm.app`     | None; use Windows Terminal                             | macOS-only.                                                                                                                    |
| [ ]  | `kitty.app`     | No native Windows build; WSLg or Windows Terminal      | Repo has `.config/kitty`; native Windows support is absent.                                                                    |
| [x]  | `WezTerm.app`   | WezTerm for Windows                                    | Native Windows build; cross-platform terminal.                                                                                 |

### Development & tools

| Keep | macOS app                   | Windows/WSL equivalent                       | Notes                                                    |
| :--: | --------------------------- | -------------------------------------------- | -------------------------------------------------------- |
| [ ]  | `Android Studio.app`        | Android Studio for Windows                   | Android development.                                     |
| [ ]  | `Docker.app`                | Docker Desktop for Windows + WSL2 backend    | Required if you keep `lazydocker`.                       |
| [ ]  | `IntelliJ IDEA.app`         | IntelliJ IDEA for Windows                    | Java/IDEA projects.                                      |
| [ ]  | `OpenCode.app`              | OpenCode CLI in WSL; desktop app for Windows | Repo config lives in `.config/opencode`.                 |
| [ ]  | `Postman.app`               | Postman for Windows                          | API testing.                                             |
| [ ]  | `Visual Studio Code.app`    | VS Code for Windows + WSL extension          | Use the WSL extension for Linux-side editing.            |
| [ ]  | `Homebrew.app`              | winget/Scoop on Windows; apt in WSL          | macOS package manager; not needed.                       |
| [ ]  | `Python 3.12 / 3.13 / 3.14` | WSL `python@3.14` + `uv` (section 5)         | macOS installers are superseded by the WSL Python setup. |
| [ ]  | `Xcode.app`                 | None; VS Code, IntelliJ IDEA, Android Studio | macOS-only toolchain.                                    |
| [ ]  | `Whisky.app`                | None; Windows runs games natively            | macOS-only Wine wrapper.                                 |
| [ ]  | `Raspberry Pi Imager.app`   | Raspberry Pi Imager for Windows              | Firmware flashing.                                       |

### Browsers

| Keep | macOS app            | Windows/WSL equivalent        | Notes                       |
| :--: | -------------------- | ----------------------------- | --------------------------- |
| [ ]  | `Brave Browser.app`  | Brave for Windows             | Chromium-based browser.     |
| [ ]  | `Google Chrome.app`  | Chrome for Windows            | Browser.                    |
| [ ]  | `Microsoft Edge.app` | Windows built-in              | No separate install needed. |
| [ ]  | `Firefox.app`        | Firefox for Windows           | Browser.                    |
| [ ]  | `Safari.app`         | None; use Edge/Chrome/Firefox | macOS-only.                 |

### Communication & productivity

| Keep | macOS app                  | Windows/WSL equivalent             | Notes                                |
| :--: | -------------------------- | ---------------------------------- | ------------------------------------ |
| [ ]  | `ClickUp.app`              | ClickUp for Windows                | Project management.                  |
| [ ]  | `Discord.app`              | Discord for Windows                | Chat.                                |
| [ ]  | `Messenger.app`            | Messenger for Windows              | Chat.                                |
| [ ]  | `Microsoft Outlook.app`    | Microsoft 365 for Windows          | Mail/calendar.                       |
| [ ]  | `Slack.app`                | Slack for Windows                  | Chat.                                |
| [ ]  | `Telegram.app`             | Telegram Desktop for Windows       | Chat.                                |
| [ ]  | `WhatsApp.localized`       | WhatsApp for Windows               | Chat.                                |
| [ ]  | `zoom.us.app`              | Zoom Workplace for Windows         | Meetings.                            |
| [ ]  | `ZoomPresence.app`         | Zoom Rooms for Windows             | Room systems.                        |
| [ ]  | `Upwork.app`               | Upwork for Windows or web          | Freelance work.                      |
| [ ]  | `Bitwarden.app`            | Bitwarden for Windows              | Passwords.                           |
| [ ]  | `Obsidian.app`             | Obsidian for Windows               | Notes.                               |
| [ ]  | `Focast.app`               | None; Windows Clock Focus sessions | macOS-only focus timer.              |
| [ ]  | `Flycut.app`               | None needed; Win+V or Ditto        | macOS clipboard manager.             |
| [ ]  | `Scroll Reverser.app`      | Third-party tool if needed         | macOS-only scroll-direction utility. |
| [ ]  | `Microsoft Excel.app`      | Microsoft 365 for Windows          | Spreadsheets.                        |
| [ ]  | `Microsoft OneNote.app`    | Microsoft 365 for Windows          | Notes.                               |
| [ ]  | `Microsoft PowerPoint.app` | Microsoft 365 for Windows          | Presentations.                       |
| [ ]  | `Microsoft Word.app`       | Microsoft 365 for Windows          | Documents.                           |
| [ ]  | `OneDrive.app`             | Windows built-in                   | Cloud storage.                       |

### Media, creative & games

| Keep | macOS app              | Windows/WSL equivalent                            | Notes                                        |
| :--: | ---------------------- | ------------------------------------------------- | -------------------------------------------- |
| [ ]  | `Adobe Creative Cloud` | Adobe Creative Cloud for Windows                  | Creative suite launcher.                     |
| [ ]  | `OBS.app`              | OBS Studio for Windows                            | Streaming/recording.                         |
| [ ]  | `VLC.app`              | VLC for Windows                                   | Media player.                                |
| [ ]  | `Transmission.app`     | Transmission or qBittorrent for Windows           | Torrent client.                              |
| [ ]  | `Steam.app`            | Steam for Windows                                 | Gaming.                                      |
| [ ]  | `Hollow Knight.app`    | Steam for Windows                                 | Game; install through Steam.                 |
| [ ]  | `GarageBand.app`       | None; Audacity or Reaper                          | macOS-only DAW.                              |
| [ ]  | `iMovie.app`           | None; Clipchamp or DaVinci Resolve                | macOS-only video editor.                     |
| [ ]  | `Keynote.app`          | None; PowerPoint                                  | macOS-only slides.                           |
| [ ]  | `Numbers.app`          | None; Excel                                       | macOS-only spreadsheet.                      |
| [ ]  | `Pages.app`            | None; Word                                        | macOS-only word processor.                   |
| [ ]  | `Utilities`            | None                                              | macOS system folder, not an app.             |
| [ ]  | `DualSenseM.app`       | None needed; Windows has native DualSense support | macOS controller utility.                    |
| [ ]  | `OpenVPN Connect`      | OpenVPN Connect for Windows                       | VPN; folder + symlink merged into one entry. |
| [ ]  | `QGIS-LTR.app`         | QGIS LTR for Windows                              | GIS.                                         |
| [ ]  | `Smart Switch`         | Samsung Smart Switch for Windows                  | Phone migration.                             |

---

## Repo requirements not in the brew list

| Keep | Item              | Why                                                              |
| :--: | ----------------- | ---------------------------------------------------------------- |
| [x]  | `bc`              | `.tmux.conf` uses it to compare tmux versions. Tiny apt package. |
| [x]  | `unzip`           | Neovim/LazyVim plugin and toolchain extraction.                  |
| [x]  | `build-essential` | `make`, `gcc`, headers for treesitter/LazyVim builds.            |
| [x]  | `win32yank`       | WSL clipboard bridge for Neovim/tmux yanks.                      |
| [x]  | TPM               | tmux plugin manager, cloned to `~/.tmux/plugins/tpm`.            |

## Extras

No extras selected. Add any package not listed above, one per line, for example:

```text
ripgrep-all
zoxide
```

---

## Next step

The installers and docs are implemented:

1. Read [`README.md`](../README.md) for installation usage.
2. See [`SCRIPTS.md`](SCRIPTS.md) for the installer reference.
3. Run `./wsl/scripts/install-all.sh --dry-run`, then `./wsl/scripts/install-all.sh`.
4. Apply configurations manually with `./wsl/configure/all.sh`; see [`CONFIGS.md`](CONFIGS.md).
5. Keep the application table as the Windows-side checklist (winget/manual); GUI apps are not installed by the WSL scripts.
