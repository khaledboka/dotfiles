-- Language-specific plugins
return {
    -- Python development
    {
        "linux-cultist/venv-selector.nvim",
        dependencies = {
            "neovim/nvim-lspconfig",
            "mfussenegger/nvim-dap",
            "mfussenegger/nvim-dap-python",
        },
        lazy = true,
        config = function()
            require("venv-selector").setup({
                pipenv_path = "/Users/kabdullatif/.virtualenvs/",
            })
        end,
        enabled = true,
    },

    -- Markdown rendering
    {
        "MeanderingProgrammer/render-markdown.nvim",
        opts = {
            checkbox = {
                enabled = true,
            },
            heading = {
                sign = true,
                -- icons = { "󰉫  ", "󰉬  ", "󰉭  ", "󰉮  ", "󰉯  ", "󰉰  " },
                position = "inline",
                width = { "full", "full", "block", "block", "block", "block" },
                right_pad = 2,
            },
            code = {
                sign = true,
            },
        },
    },
}
