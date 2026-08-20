-- Color schemes and themes
local themes = {
    kanagawa = { "rebelot/kanagawa.nvim" },
    dracula = { "Mofiqul/dracula.nvim" },
    gruvbox = {
        "ellisonleao/gruvbox.nvim",
        opts = {
            overrides = {
                Folded = { fg = nil, bg = "#1d2021" },
            },
            transparent_mode = true,
        },
    },
    ayu = {
        "Shatur/neovim-ayu",
        config = function()
            require("ayu").setup({
                mirage = false,
            })
        end,
    },
    catppuccin = {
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
    astrotheme = {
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
    material = {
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
    ["github-theme"] = {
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
    ["vhs-era"] = {
        "mistweaverco/vhs-era-theme.nvim",
        opts = {
            italic_comments = true,
            disable_cache = false,
            hot_reload = false,
        },
    },
}

-- teide is always loaded (used by lualine theme)
local teide = {
    "serhez/teide.nvim",
    lazy = false,
    priority = 1000,
    opts = {
        transparent = true,
    },
}

-- select the colorscheme at startup via vim.g.colorscheme
local selected = vim.g.colorscheme or "catppuccin"
return { themes[selected] or themes.catppuccin, teide }
