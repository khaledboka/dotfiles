-- Color schemes and themes
return {
    -- kanagawa colorscheme
    { "rebelot/kanagawa.nvim" },
    -- dracula colorscheme
    { "Mofiqul/dracula.nvim" },
    -- gruvbox colorscheme
    {
        "ellisonleao/gruvbox.nvim",
        opts = {
            overrides = {
                Folded = { fg = nil, bg = "#1d2021" },
            },
            transparent_mode = true,
        },
    },
    -- neovim-ayu
    {
        "Shatur/neovim-ayu",
        config = function()
            require("ayu").setup({
                mirage = false,
            })
        end,
    },
    -- catppuccin
    {
        "catppuccin/nvim",
        name = "catppuccin",
        opts = {
            transparent_background = true,
            styles = {
                comments = { "italic" },
                functions = { "italic" },
                variables = { "italic" },
                conditionals = {},
                loops = {},
                keywords = {},
                strings = {},
                numbers = {},
                booleans = {},
                properties = {},
                types = {},
                operators = {},
            },
            color_overrides = {
                all = {},
                latte = {},
                frappe = {},
                macchiato = {},
                mocha = {},
            },
        },
    },
    -- astrotheme
    {
        "AstroNvim/astrotheme",
        opts = {
            style = {
                transparent = true,
                inactive = true,
                float = true,
                neotree = true,
                border = true,
                title_invert = true,
                italic_comments = true,
                simple_syntax_colors = true,
            },
        },
    },
    -- material
    {
        "marko-cerovac/material.nvim",
        plugins = {
            "dap",
            "dashboard",
            "gitsigns",
            "hop",
            "indent-blankline",
            "lspsaga",
            "mini",
            "neogit",
            "neorg",
            "nvim-cmp",
            "nvim-navic",
            "nvim-tree",
            "nvim-web-devicons",
            "sneak",
            "trouble",
            "which-key",
        },
    },
    -- github
    {
        "projekt0n/github-nvim-theme",
        name = "github-theme",
        opts = {
            options = {
                transparent = true,
                styles = {
                    comments = "italic",
                    keywords = "bold",
                    types = "italic,bold",
                },
            },
        },
    },
    -- vhs-era
    {
        "mistweaverco/vhs-era-theme.nvim",
        opts = {
            italic_comments = true,
            disable_cache = false,
            hot_reload = false,
        },
    },
    -- teide
    {
        "serhez/teide.nvim",
        lazy = false,
        priority = 1000,
        opts = {
            transparent = true,
        },
    },
}
