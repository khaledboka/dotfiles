local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  -- bootstrap lazy.nvim
  -- stylua: ignore
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(vim.env.LAZY or lazypath)

-- fix vim, tmux and terminal true colors
-- https://gist.github.com/andersevenrud/015e61af2fd264371032763d4ed965b6
-- use terminal true color, this avoids tmux color not the same issues
-- make sure the terminal like wezterm or kitty has:
-- TERM: xterm-256color
-- make sure tmux has the following settings
-- set -g default-terminal "tmux-256color"
-- set -ag terminal-overrides ",xterm-256color:RGB"
vim.o.termguicolors = true

-- setup lazyvim and its plugins
require("lazy").setup({
    defaults = {
        -- By default, only LazyVim plugins will be lazy-loaded. Your custom plugins will load during startup.
        -- If you know what you're doing, you can set this to `true` to have all your custom plugins lazy-loaded by default.
        lazy = true,
        -- It's recommended to leave version=false for now, since a lot the plugin that support versioning,
        -- have outdated releases, which may break your Neovim install.
        version = false, -- always use the latest git commit
        -- version = "*", -- try installing the latest stable version for plugins that support semver
    },
    checker = { enabled = true }, -- automatically check for plugin updates
    spec = {
        -- add LazyVim and import its plugins
        { "LazyVim/LazyVim", import = "lazyvim.plugins" },
        -- extra javascript / typescript
        { import = "lazyvim.plugins.extras.lang.typescript" },
        -- { import = "lazyvim.plugins.extras.lang.json" },
        { import = "lazyvim.plugins.extras.linting.eslint" },
        { import = "lazyvim.plugins.extras.formatting.prettier" },
        -- coding
        { import = "lazyvim.plugins.extras.coding.mini-surround" },
        -- python
        -- { import = "lazyvim.plugins.extras.lang.python" },
        -- extra docker
        { import = "lazyvim.plugins.extras.lang.docker" },
        -- extra java
        { import = "lazyvim.plugins.extras.lang.java" },
        -- extra yaml
        { import = "lazyvim.plugins.extras.lang.yaml" },
        -- c/c++
        { import = "lazyvim.plugins.extras.lang.clangd" },
        -- cmake
        { import = "lazyvim.plugins.extras.lang.cmake" },
        -- terraform
        { import = "lazyvim.plugins.extras.lang.terraform" },
        -- extra util
        { import = "lazyvim.plugins.extras.util.mini-hipatterns" },
        -- extra ai
        { import = "lazyvim.plugins.extras.ai.sidekick" },
        -- { import = "lazyvim.plugins.extras.ai.supermaven" },
        -- import/override with your plugins
        { import = "plugins" },
    },
    performance = {
        rtp = {
            -- disable some rtp plugins
            disabled_plugins = {
                "gzip",
                -- "matchit",
                -- "matchparen",
                -- "netrwPlugin",
                "tarPlugin",
                "tohtml",
                "tutor",
                "zipPlugin",
            },
        },
    },
})
