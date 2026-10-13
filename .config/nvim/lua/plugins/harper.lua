return {
    {
        "mason-org/mason.nvim",
        opts = function(_, opts)
            opts.ensure_installed = opts.ensure_installed or {}
            vim.list_extend(opts.ensure_installed, { "harper-ls" })
        end,
    },
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                harper_ls = {
                    settings = {
                        ["harper-ls"] = {
                            linters = {
                                SpellCheck = true,
                                SpelledNumbers = false,
                                AnA = true,
                                SentenceCapitalization = true,
                                UnclosedQuotes = true,
                                WrongQuotes = false,
                                LongSentences = false,
                                RepeatedWords = true,
                                Spaces = true,
                                Matcher = true,
                                CorrectNumberSuffix = true,
                            },
                            codeActions = {
                                ForceStable = false,
                            },
                            markdown = {
                                IgnoreLinkTitle = true,
                            },
                            diagnosticSeverity = "hint",
                            isolateEnglish = false,
                        },
                    },
                },
            },
        },
    },
}
