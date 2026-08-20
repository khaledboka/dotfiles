return {
    "rcarriga/nvim-dap-ui",
    opts = {
        layouts = {
            {
                elements = {
                    { id = "repl", size = 0.2 },
                    { id = "breakpoints", size = 0.2 },
                    { id = "scopes", size = 0.2 },
                    { id = "expressions", size = 0.2 },
                    { id = "stacks", size = 0.2 },
                },
                size = 20, -- Height
                position = "bottom",
            },
        },
    },
}
