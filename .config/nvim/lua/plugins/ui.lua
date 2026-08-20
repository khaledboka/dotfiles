-- UI plugins: Dashboard, status line, notifications, file explorer
local header = require("config.ansi_headers")
local snakes = require("snacks")

return {
    -- folke/snacks.nvim
    {
        "folke/snacks.nvim",
        keys = {
            { "<leader>gs", false }, -- Git Status
        },
        opts = {
            laztgit = { enabled = true },
            zen = {
                enabled = true,
                toggles = {
                    dim = false,
                    git_signs = true,
                    mini_diff_signs = true,
                },
                show = {
                    statusline = true,
                },
            },
            dashboard = {
                enabled = true,
                preset = { header = header.build_up_more },
            },
            picker = {
                sources = {
                    files = {
                        hidden = true,
                    },
                    buffers = {
                        current = true, -- don't show current buffer
                        sort_lastused = true,
                        win = {
                            input = {
                                keys = {
                                    ["<c-d>"] = {
                                        "bufdelete",
                                        mode = { "n", "i" },
                                    },
                                },
                            },
                        },
                    },
                },
            },
        },
    },
    -- Status line
    {
        "nvim-lualine/lualine.nvim",
        opts = {
            options = {
                section_separators = { left = "", right = "" },
                theme = "teide",
            },
        },
    },
    -- Notifications
    {
        "rcarriga/nvim-notify",
        opts = {
            stages = "static",
        },
    },
    -- File explorer
    {
        "stevearc/oil.nvim",
        lazy = false,
        opts = {
            columns = {
                "icon",
            },
            win_options = {
                spell = true,
            },
            view_options = {
                show_hidden = true,
            },
        },
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("oil").setup({
                columns = {
                    "icon",
                },
                win_options = {
                    spell = true,
                },
                view_options = {
                    show_hidden = true,
                },
            })
        end,
    },
    -- Typing practice
    {
        "nvzone/typr",
        dependencies = "nvzone/volt",
        opts = {},
        cmd = { "Typr", "TyprStats" },
    },
    -- vim tmux navigation
    -- follow the plugin docs on github for full installation
    {
        "christoomey/vim-tmux-navigator",
        cmd = {
            "TmuxNavigateLeft",
            "TmuxNavigateDown",
            "TmuxNavigateUp",
            "TmuxNavigateRight",
            "TmuxNavigatePrevious",
            "TmuxNavigatorProcessList",
        },
        keys = {
            { "<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>" },
            { "<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>" },
            { "<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>" },
            { "<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>" },
            { "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>" },
        },
    },
}
