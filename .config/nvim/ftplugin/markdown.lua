local utils = require("config.utils")

vim.keymap.set("n", "<leader>cx", utils.check_checkbox, {
    buffer = true,
    desc = "Check checkbox - [ ] -> - [x]",
})
vim.keymap.set("v", "<leader>cx", utils.check_checkbox_visual, {
    buffer = true,
    desc = "Check checkbox (visual)",
})
vim.keymap.set("n", "<leader>c<space>", utils.uncheck_checkbox, {
    buffer = true,
    desc = "Uncheck checkbox - [x] -> - [ ]",
})
vim.keymap.set("v", "<leader>c<space>", utils.uncheck_checkbox_visual, {
    buffer = true,
    desc = "Uncheck checkbox (visual)",
})
vim.keymap.set("n", "<leader>ct", utils.toggle_checkbox, {
    buffer = true,
    desc = "Toggle checkbox - [ ] <-> - [x]",
})
vim.keymap.set("v", "<leader>ct", utils.toggle_checkbox_visual, {
    buffer = true,
    desc = "Toggle checkbox (visual)",
})
