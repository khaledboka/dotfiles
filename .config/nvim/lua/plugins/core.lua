-- Core plugins: LazyVim, LSP, completion
local header = require("config.ansi_headers")

return {
    -- LazyVim core
    {
        "LazyVim/LazyVim",
        opts = {
            -- colorscheme = "github_dark_tritanopia",
            -- colorscheme = "teide-darker",
            colorscheme = "catppuccin-mocha",
        },
    },
    -- Completion
    {
        "saghen/blink.cmp",
        opts = {
            completion = {
                menu = {
                    border = "rounded",
                    winhighlight = "Normal:None,FloatBorder:None,CursorLine:BlinkCmpMenuSelection,Search:None",
                    draw = {
                        columns = {
                            { "kind_icon" },
                            { "label", "label_description", gap = 1 },
                            { "kind" },
                            { "source_id" },
                        },
                        components = {
                            source_id = {
                                highlight = "None",
                            },
                        },
                    },
                },
                documentation = {
                    window = {
                        border = "rounded",
                    },
                },
            },
        },
    },
    -- Package management
    {
        "vhyrro/luarocks.nvim",
        priority = 1000,
        config = true,
    },
}
