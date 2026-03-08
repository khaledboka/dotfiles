-- Editor plugins: Git, symbols, search, navigation
return {
    -- Git integration
    {
        "lewis6991/gitsigns.nvim",
        config = function(_, opts)
            require("gitsigns").setup(opts)
            vim.api.nvim_set_hl(
                0,
                "GitSignsCurrentLineBlame",
                { link = "Comment" }
            )
        end,
        keys = {
            {
                "<leader>gbl",
                "<cmd>Gitsigns blame_line<CR>",
                desc = "Git Blame Current Line",
            },
        },
        opts = {
            signs = {
                add = { text = "+" },
                change = { text = "+" },
                delete = { text = "_" },
                topdelete = { text = "‾" },
                changedelete = { text = "~" },
                untracked = { text = "┆" },
            },
            signs_staged = {
                add = { text = "+" },
                change = { text = "+" },
                delete = { text = "_" },
                topdelete = { text = "‾" },
                changedelete = { text = "~" },
                untracked = { text = "┆" },
            },
            numhl = false,
            linehl = false,
            word_diff = false,
            current_line_blame = true,
        },
    },

    -- Fuzzy finder
    {
        "ibhagwan/fzf-lua",
        keys = {
            {
                "<leader><space>",
                function()
                    Snacks.picker.buffers()
                end,
                desc = "Opened Buffers",
            },
            -- {
            --     "<leader>ss",
            --     function()
            --         FzfLua.spell_suggest()
            --     end,
            --     desc = "Spell Suggest",
            -- },
        },
    },

    -- Symbols outline
    {
        "simrat39/symbols-outline.nvim",
        cmd = "SymbolsOutline",
        keys = {
            {
                "<leader>cs",
                "<cmd>SymbolsOutline<cr>",
                desc = "Symbols Outline",
            },
        },
        opts = {
            position = "right",
        },
    },
}
