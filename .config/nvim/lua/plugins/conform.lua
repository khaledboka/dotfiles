return {
    "stevearc/conform.nvim",
    opts = {
        formatters = {
            prettier = {
                -- Override the default [".gitignore", ".prettierignore"] so
                -- gitignored files are not silently skipped.
                prepend_args = { "--ignore-path", ".prettierignore" },
            },
        },
    },
}
