-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Editor behavior
vim.opt.spelllang = "en_us"
vim.opt.spell = true
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 8
vim.opt.wrap = false
vim.opt.linebreak = true

-- UI settings
vim.opt.colorcolumn = "80"
vim.opt.cursorline = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.termguicolors = true

-- Window settings
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.splitkeep = "cursor"

-- Tab settings
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- List characters
vim.opt.list = true
vim.opt.listchars = {
    tab = "→ ",
    trail = "·",
    extends = "⟩",
    precedes = "⟨",
    nbsp = "␣",
}

-- Statusline and winbar
vim.opt.showmode = false -- Don't show mode since we have a statusline
vim.opt.showcmd = false
vim.opt.ruler = false

-- Command line
vim.opt.cmdheight = 1
vim.opt.showtabline = 2

-- Mouse
vim.opt.mouse = "a"
vim.opt.mousemodel = "extend"

-- Performance
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.redrawtime = 10000

-- Better diff
vim.opt.diffopt:append("algorithm:patience")
vim.opt.diffopt:append("indent-heuristic")

-- Conceal level for markdown and other formats
vim.opt.conceallevel = 2

-- File handling
vim.opt.viewoptions:append("folds") -- remember folds
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false
vim.opt.undofile = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- Completion
vim.opt.completeopt = "menu,menuone,noselect"
vim.opt.pumheight = 10

-- Global settings
vim.g.autoformat = false -- disable auto format on save
vim.diagnostic.enable(false) -- disable diagnostics display
vim.g.lazyvim_picker = "snacks" -- set lazyvim picker to snacks


-- Cursor settings
vim.opt.guicursor =
    "n-v-c-sm:block-blinkon500-blinkoff500,i-ci-ve:ver25-blinkon500-blinkoff500,r-cr-o:hor20,t:block-blinkon500-blinkoff500-TermCursor"

-- LSP hover customization
local hover = vim.lsp.buf.hover
vim.lsp.buf.hover = function()
    return hover({
        border = "single",
        max_width = math.floor(vim.o.columns * 0.3),
        max_height = math.floor(vim.o.lines * 0.4),
    })
end

-- LSP Server to use for Python.
-- Set to "basedpyright" to use basedpyright instead of pyright.
-- vim.g.lazyvim_python_lsp = "pyright"
-- Set to "ruff_lsp" to use the old LSP implementation version.
-- vim.g.lazyvim_python_ruff = "ruff"
