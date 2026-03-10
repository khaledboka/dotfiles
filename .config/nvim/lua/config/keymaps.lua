-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- File operations
vim.keymap.set("n", "<leader>r", function()
    Snacks.dashboard.pick("registers")
end, { desc = "Search Registers" })

vim.keymap.set("n", "<leader>o", "<Cmd>Oil<CR>", { desc = "Oil File Explorer" })

vim.keymap.set("n", "<leader>/", function()
    Snacks.dashboard.pick("live_grep", { cwd = LazyVim.root() })
end, { desc = "Live Grep" })

vim.keymap.set("n", "<C-p>", function()
    Snacks.dashboard.pick("files", { cwd = LazyVim.root() })
end, { desc = "Find Files" })

vim.keymap.set("n", "<leader><space>", function()
    Snacks.picker.buffers()
end, { desc = "Open Buffer Picker" })

-- Window management
vim.keymap.set(
    "n",
    "<leader>wh",
    "<Cmd>vertical resize +30<CR>",
    { desc = "Increase window width" }
)
vim.keymap.set(
    "n",
    "<leader>wl",
    "<Cmd>vertical resize -30<CR>",
    { desc = "Decrease window width" }
)
vim.keymap.set(
    "n",
    "<leader>wk",
    "<Cmd>resize +10<CR>",
    { desc = "Increase window height" }
)
vim.keymap.set(
    "n",
    "<leader>wj",
    "<Cmd>resize -10<CR>",
    { desc = "Decrease window height" }
)

-- Buffer operations
vim.keymap.set("n", "<leader>bl", function()
    ShowAndCopyPath()
end, { desc = "Copy buffer path" })

vim.keymap.set(
    "n",
    "<leader>bR",
    "<Cmd>bufdo e!<CR>",
    { desc = "Refresh all buffers" }
)

function ShowAndCopyPath()
    local filepath = vim.fn.expand("%:p")
    vim.fn.setreg("+", filepath)
    vim.notify("Copied: " .. filepath, vim.log.levels.INFO)
end
