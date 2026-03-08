-- You might also want to set standard line numbers for clarity:
vim.opt.number = true

-- Set 'rnu' (relative number)
-- This displays relative line numbers next to the current line.
vim.opt.relativenumber = true

-- Set 'nowrap'
-- This prevents lines from wrapping around; you must scroll horizontally to see the full line.
vim.opt.wrap = false

-- Enable syntax highlighting
-- Syntax is enabled by default in modern Neovim, but this command explicitly loads default highlighting groups.
vim.cmd('syntax enable')


