return {
    {
        "mason-org/mason.nvim",
        opts = function(_, opts)
            opts.ensure_installed = opts.ensure_installed or {}
            vim.list_extend(opts.ensure_installed, { "lemminx" })
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter",
        opts = { ensure_installed = { "xml" } },
    },
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                lemminx = {},
            },
        },
        init = function()
            vim.filetype.add({
                extension = {
                    xsd = "xml",
                    xsl = "xml",
                    xslt = "xml",
                    svg = "xml",
                },
            })
        end,
    },
}
