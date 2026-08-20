local pyright_server = {
    settings = {
        pyright = {
            -- Using Ruff's import organizer
            disableOrganizeImports = true,
        },
        python = {
            analysis = {
                -- Ignore all files for analysis to exclusively use Ruff for linting
                ignore = { "*" },
            },
        },
    },
}
return {
    {
        "neovim/nvim-lspconfig",
        opts = {
            -- disable inlay_hints
            inlay_hints = { enabled = false },
            -- servers configurations
            servers = {
                pyright = pyright_server,
                ["*"] = {
                    keys = {
                        -- override the current search symbol keymap
                        {
                            "<leader>ss",
                            function()
                                Snacks.picker.spelling()
                            end,
                            desc = "Spell Suggest",
                        },
                    },
                },
            },
        },
    },
}
