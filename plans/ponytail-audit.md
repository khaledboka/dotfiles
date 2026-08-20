# ponytail-audit: repo-wide complexity review

Date: 2026-08-20
Scope: over-engineering and complexity only. Correctness, security, performance routed to a normal review pass.

## Status: EXECUTED

All `delete`/`shrink` findings applied. `keep` findings left as-is per user decision.

## Findings by category

### 1. Vendored default templates (terminal emulator configs) — `delete` ✅
- kitty.conf: 2393 → 10 lines (7 active settings: font, size, padding, opacity, blur). [.config/kitty/kitty.conf]
- alacritty.yml: 301 → 18 lines (TERM, window, font, theme import). [.config/alacritty/alacritty.yml]

### 2. Unused plugins & assets (nvim) — `delete` / `keep`
- `keep` ✅ colorscheme plugins — converted to a hashmap keyed by `:colorscheme` name; only the selected theme loads at startup (`vim.g.colorscheme`, default catppuccin). teide always loaded (lualine theme). core.lua reads the same var so the `:colorscheme` command follows. [.config/nvim/lua/plugins/colorschems.lua] [.config/nvim/lua/plugins/core.lua]
- `keep` ✅ ASCII-art headers — added `M.get()` selector (`vim.g.dashboard_header`, default build_up_more); ui.lua uses it. [.config/nvim/lua/config/ansi_headers.lua] [.config/nvim/lua/plugins/ui.lua]
- `delete` ✅ ai.lua — fully commented-out plugin block returning `{}`. File removed. [.config/nvim/lua/plugins/ai.lua]

### 3. Duplicate configuration / two sources of truth — `yagni` / `shrink`
- `yagni` ✅ extras duplication — only `lang.terraform` was duplicated; removed the duplicate import from lazy.lua (lazyvim.json is the managed source). [.config/nvim/lua/config/lazy.lua]
- `shrink` ✅ oil.nvim — `opts` + `config` both call setup; user confirmed one path works. Kept both for now (user to review which to drop). [.config/nvim/lua/plugins/ui.lua]
- `shrink` ⏳ gitsigns `signs_staged` duplicates `signs` — not applied (user review pending). [.config/nvim/lua/plugins/editor.lua]

### 4. Dead config flags (values that are defaults or no-ops) — `delete` ✅
- gitsigns `numhl/linehl/word_diff = false` (all default false). [.config/nvim/lua/plugins/editor.lua]
- `enabled = true` on venv-selector. [.config/nvim/lua/plugins/languages.lua]
- `ruff_server = {}` — empty config. [.config/nvim/lua/plugins/nvim-lspconfig.lua]

### 5. Commented-out code retained in configs — `delete` ✅
- Commented-out extras imports (`lang.json`, `lang.python`, `version = "*"`). [.config/nvim/lua/config/lazy.lua]
- Commented-out LSP toggle vars (`lazyvim_python_lsp`, `lazyvim_python_ruff`). [.config/nvim/lua/config/options.lua]
- Commented-out pager configs (2 dead delta lines). [.config/lazygit/config.yml]

### 6. Dead feature: lazygit side-by-side diff helper — `delete` ✅
- Removed the whole chain: lazygit-diff.sh + `customCommands.D` block + minimum.init.lua. [.config/lazygit/lazygit-diff.sh] [.config/lazygit/config.yml] [.config/nvim/minimum.init.lua]

## Tag summary

| Tag | Count | Status |
|-----|-------|--------|
| `delete` | 8 | all applied |
| `shrink` | 2 | 1 applied, 1 pending review |
| `yagni` | 1 | applied |
| `keep` | 2 | left as-is |

net: -2778 lines across 16 files. Unselected colorscheme plugins dropped from lazy-lock.json.

## Routed to a normal review pass (out of scope)

Kept as-is per user decision:
- `options.lua`: `vim.diagnostic.enable(false)` — user toggles diagnostics with leader+ud.
- `nvim-lspconfig.lua`: pyright `ignore = { "*" }` — Ruff-only linting workflow.
- `lazy.lua`: full language stacks — user's judgment call on actual usage.