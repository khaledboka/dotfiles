local header = require("config.ansi_headers")

return {
    "folke/snacks.nvim",
    keys = {
        { "<leader>gs", false }, -- Git Status
    },
    opts = {
        image = {
            -- WSL terminals don't expose kitty/wezterm/ghostty to Linux.
            enabled = vim.env.WSL_DISTRO_NAME == nil,
            doc = {
                enabled = true,
                inline = true,
                float = true,
                max_width = 80,
                max_height = 40,
            },
        },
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
            preset = { header = header.get() },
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
}
