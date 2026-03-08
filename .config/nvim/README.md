# 💤 LazyVim khaledboka configuration

## Overview

khaledboka configuration on top of LazyVim configuration

## Roadmap

**Planned Features:**

- [ ] better autocomplete
  - [ ] show copilot suggestions
  - [x] show snippets first in case of empty line
    - `blink.cmp` plugin
    - complex to implement via sorting function
    - however friendly snippets are good
  - [x] show lsp suggestions
- [ ] fix the cursor `show/hide` issue
- [ ] better neovim config code structure
- [ ] better lualine
  - [ ] stop showing the current buffer progress i.e. `class.function.attr....`
  - [ ] show the full file path
- [x] better project.nvim support according to the current tmux project
- [x] better md theme
- [ ] push `.config` directory to a GitHub repository

**Items to learn:**

- [x] learn how to use project.nvim
  - using `:ProjectRoot` command to add new project to the list
  - using `<leader>fp` to manage the projects list
- [x] using md instead of yaml
  - [x] md instead of yaml
  - [x] copy / paste as markdown in clickup --> pretty useful

---

## NeoVim Project Ideas

- Snippets async search with fzf-lua preview
