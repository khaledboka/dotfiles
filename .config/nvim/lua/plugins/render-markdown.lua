local old = {
    checkbox = {
        enabled = true,
    },
    heading = {
        sign = true,
        position = "inline",
        width = { "full", "full", "block", "block", "block", "block" },
        right_pad = 2,
    },
    code = {
        sign = true,
    },
}

local opencode = {
    heading = {
        sign = true,
        position = "inline",
        width = "block",
        min_width = 80,
        right_pad = 1,
        backgrounds = {},
        foregrounds = {},
    },
    code = {
        width = "block",
        border = "thin",
        left_pad = 1,
        right_pad = 1,
    },
    bullet = {
        icons = { "●", "○", "◆", "◇" },
    },
    checkbox = {
        unchecked = { icon = "󰄱 " },
        checked = { icon = "󰱒 " },
    },
    quote = { repeat_linebreak = true },
    pipe_table = { preset = "round" },
}

-- choose active: `opencode` (opencode-like) or `old`
local active = opencode

return {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = active,
    keys = {
        {
            "<leader>um",
            "<cmd>RenderMarkdown toggle<cr>",
            desc = "Toggle Markdown Render",
        },
    },
    config = function(_, opts)
        require("render-markdown").setup(opts)
        -- set highlight groups for headings and use bold text
        for i = 1, 6 do
            vim.api.nvim_set_hl(0, "RenderMarkdownH" .. i, { bold = true })
            vim.api.nvim_set_hl(
                0,
                "@markup.heading." .. i .. ".markdown",
                { bold = true }
            )
            vim.api.nvim_set_hl(0, "markdownH" .. i, { bold = true })
        end
    end,
}
