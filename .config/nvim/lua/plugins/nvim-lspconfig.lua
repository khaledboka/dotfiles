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
local ruff_server = {}
return {
    {
        "neovim/nvim-lspconfig",
        opts = {
            -- disable inlay_hints
            inlay_hints = { enabled = false },
            -- servers configurations
            servers = {
                pyright = pyright_server,
                ruff = ruff_server,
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
